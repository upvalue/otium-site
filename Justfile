update-remotes:
  git submodule update --remote otium

# Rebuild the playground's WebAssembly REPL from an Otium checkout
playground otium="~/code/otium":
    cd {{otium}}/web && just dist
    cp {{otium}}/web/dist/worker.js {{otium}}/web/dist/otium-web.js {{otium}}/web/dist/otium-web.wasm public/playground/
    chmod -x public/playground/otium-web.wasm
    @echo "Built from Otium commit $(git -C {{otium}} rev-parse --short HEAD)"
