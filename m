From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking vendored Brotli decoders
Date: Sat, 24 Oct 2026 16:31:41 +0000
Message-ID: <578375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578375
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluated against 1ee4ed5c928131c7d150e6fcec33203f25d18bc8 on Linux x86_64. Only the package in cache.

Used a variant of [grep-nixos-cache](https://github.com/delroth/grep-nixos-cache) with the markers indicated in https://github.com/trailofbits/brotli-checker/tree/main/skills%2Fbrotli-checker%2Fscripts

Re-triaged afterwards using LLMs to dedupe stuff.

## Vendored C decoder

### .NET runtime (vendors brotli 1.1.0)

dotnet/runtime vendors brotli 1.1.0 in `src/native/external/brotli`.

- [x] `crossmacro` (`lib/crossmacro/.CrossMacro.UI-wrapped`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10.vmr` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10_0_4xx.vmr` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_11.vmr` (`…/native/libbrotlidec.a`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_9.vmr` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `helion` (`lib/helion/Helion`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `lumafly` (`lib/lumafly/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `melonloader-installer` (`lib/melonloader-installer/MelonLoader.Installer.Linux`) https://github.com/NixOS/nixpkgs/pull/579247 https://github.com/NixOS/nixpkgs/pull/576189
- [x] `dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-linux-x64` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64` (`…/native/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-linux-x64` (`…/native/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64` (`…/native/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64` (`…/native/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64` (`…/native/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64` (`…/native/libbrotlidec.a`)
- [x] `naps2` (`lib/naps2/naps2`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `officecli` (`lib/officecli/officecli`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `powershell` (`share/powershell/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `pupdate` (`lib/pupdate/pupdate`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `rockstarlang` (`lib/rockstarlang/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler` (`…/framework/libSystem.IO.Compression.Native.a`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost` (`…/native/singlefilehost`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `slsk-batchdl` (`lib/slsk-batchdl/sldl`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `tkmm` (`lib/Tkmm/Tkmm`) https://github.com/NixOS/nixpkgs/pull/579247
- [x] `vscode-extensions.tboby.cwtools-vscode` (`…/linux-x64/libSystem.IO.Compression.Native.so`) https://github.com/NixOS/nixpkgs/pull/579247

### DuckDB (vendors brotli 1.1.0)

- [ ] `duckdb` (`bin/duckdb`)
- [ ] `duckdb-odbc` (`lib/libduckdb_odbc.so`)
- [ ] `postgresql15Packages.pg_duckdb` (`lib/pg_duckdb.so`)
- [ ] `postgresql14Packages.pg_duckdb` (`lib/pg_duckdb.so`)
- [ ] `postgresqlPackages.pg_duckdb` (`lib/pg_duckdb.so`)
- [ ] `postgresql16Packages.pg_duckdb` (`lib/pg_duckdb.so`)
- [ ] `postgresql17Packages.pg_duckdb` (`lib/pg_duckdb.so`)
- [ ] `python313Packages.duckdb` (`…/site-packages/_duckdb.cpython-313-x86_64-linux-gnu.so`)
- [ ] `python314Packages.duckdb` (`…/site-packages/_duckdb.cpython-314-x86_64-linux-gnu.so`)

### Godot (vendors brotli 1.1.0)

- [ ] `godot_4_3-export-templates-bin` (`share/godot/export_templates/4.3.stable/linux_debug.arm32`)
- [ ] `godot_4_4-export-templates-bin` (`share/godot/export_templates/4.4.1.stable/linux_debug.arm32`)
- [ ] `godot_4_5-export-templates-bin` (`share/godot/export_templates/4.5.1.stable/linux_debug.arm32`)
- [ ] `godot_4_6-export-templates-bin` (`share/godot/export_templates/4.6.3.stable/linux_debug.arm32`)
- [ ] `godot-export-templates-bin` (`share/godot/export_templates/4.7.2.stable/linux_debug.arm32`)
- [ ] `godotPackages_4_3.export-templates-mono-bin` (`…/4.3.stable.mono/linux_debug.arm32`)
- [ ] `godotPackages_4_4.export-templates-mono-bin` (`…/4.4.1.stable.mono/linux_debug.arm32`)
- [ ] `godotPackages_4_5.export-templates-mono-bin` (`…/4.5.1.stable.mono/linux_debug.arm32`)
- [ ] `godotPackages_4_6.export-templates-mono-bin` (`…/4.6.3.stable.mono/linux_debug.arm32`)
- [ ] `godotPackages.export-templates-mono-bin` (`…/4.7.2.stable.mono/linux_debug.arm32`)
- [ ] `godot3` (`bin/.godot3-wrapped`)
- [ ] `godot3-debug-server` (`bin/godot3-debug-server`)
- [ ] `godot3-headless` (`bin/.godot3-headless-wrapped`)
- [ ] `godot3-mono` (`bin/.godot3-mono-wrapped`)
- [ ] `godot3-mono-debug-server` (`bin/godot3-mono-debug-server`)
- [ ] `godot3-mono-headless` (`bin/.godot3-mono-headless-wrapped`)

### Prebuilt Node.js binaries

- [ ] `codegraph` (`lib/codegraph/node`)
- [ ] `graalvmPackages.graalnodejs` (`bin/node`)
- [ ] `heroku` (`share/heroku/bin/node`)
- [ ] `meteor` (`…/bin/node`)
- [ ] `nwjs-sdk` (`share/nwjs/lib/libnode.so`)
- [ ] `nwjs` (`share/nwjs/lib/libnode.so`)
- [ ] `trilium-server` (`share/trilium-server/node/bin/node`)
- [ ] `vscode-extensions.tsyesika.guile-scheme-enhanced` (`…/bin/node`)

### Bun and Bun-compiled binaries

`bun build --compile` embeds the Bun runtime, so these binaries need a rebuild after a fixed Bun release.

- [x] `bun` (`bin/bun`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `cyberstrike` (`bin/.cyberstrike-wrapped`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `equibop` (`opt/Equibop/resources/arrpc/arrpc`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `filen-cli` (`bin/.filen-wrapped`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `gitlab-duo` (`bin/.duo-wrapped`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `hunk` (`bin/hunk`) https://github.com/NixOS/nixpkgs/pull/577354
- [x] `opencode` (`bin/.opencode-wrapped`) https://github.com/NixOS/nixpkgs/pull/577354

### Cloudflare workerd

Prebuilt `@cloudflare/workerd-linux-64` npm binaries shipped inside these packages.

- [ ] `astro-language-server` (`…/bin/workerd`)
- [ ] `opentofu-mcp-server` (`…/bin/workerd`)
- [ ] `rsshub` (`…/bin/workerd`)
- [ ] `wrangler` (`…/bin/workerd`)

### ML frameworks

Brotli is pulled in through the Bazel or vendored dependency trees.

- [ ] `catboost` (`bin/catboost`)
- [ ] `python313Packages.array-record` (`…/python/array_record_module.so`)
- [ ] `python313Packages.catboost` (`lib/python3.13/site-packages/catboost/_catboost.so`)
- [ ] `python313Packages.jaxlib` (`lib/python3.13/site-packages/jaxlib/libjax_common.so`)
- [ ] `python313Packages.tensorflow` (`…/tensorflow/libtensorflow_framework.so.2`)
- [ ] `python314Packages.array-record` (`…/python/array_record_module.so`)
- [ ] `python314Packages.catboost` (`lib/python3.14/site-packages/catboost/_catboost.so`)
- [ ] `python314Packages.jaxlib` (`lib/python3.14/site-packages/jaxlib/libjax_common.so`)

### Go binaries with an embedded C decoder (cgo)

Go binaries that link a C brotli decoder through cgo. The Go module versions are listed separately.

- [ ] `otel-desktop-viewer` (`bin/otel-desktop-viewer`)
- [ ] `pomerium` (`bin/pomerium`)
- [ ] `powerpipe` (`bin/.powerpipe-wrapped`)
- [ ] `sq` (`bin/portsakila`)
- [ ] `squix` (`bin/squix`)
- [ ] `usql` (`bin/usql`)

### ImageMagick Magick.Native (bundled in .NET apps)

Prebuilt `Magick.Native` shipped through NuGet.

- [ ] `shoko` (`lib/shoko/Magick.Native-Q8-x64.dll.so`)
- [ ] `undertalemodcli` (`lib/undertalemodcli/Magick.Native-Q8-x64.dll.so`)

### Other

Packages that vendor or statically link their own copy.

- [x] `_7zip-zstd` (`lib/7zip/7z.so`) https://github.com/NixOS/nixpkgs/pull/582432
- [ ] `arrow` (`libexec/Arrow`)
- [ ] `curl-impersonate` (`bin/curl-impersonate`)
- [ ] `deepseek-harness` (`…/claude-agent-sdk-linux-x64/claude`)
- [ ] `edk2` (`BaseTools/Source/C/BrotliCompress/brotli/c/dec/decode.o`)
- [ ] `github-desktop` (`share/github-desktop/resources/app/copilot/copilot`)
- [ ] `jfbview` (`bin/jfbview`)
- [ ] `koreader` (`lib/koreader/libs/libfreetype.so.6`)
- [ ] `lzbench` (`bin/lzbench`)
- [ ] `material-maker` (`share/material-maker/material-maker`)
- [x] `miro` (`bin/.miro-pdf-wrapped`) https://github.com/NixOS/nixpkgs/pull/582727
- [ ] `pyfa` (`share/pyfa/app/libbrotlidec.so.1`)
- [ ] `python313Packages.pillow-jxl-plugin` (`…/pillow_jxl/pillow_jxl.cpython-313-x86_64-linux-gnu.so`)
- [ ] `python314Packages.pillow-jxl-plugin` (`…/pillow_jxl/pillow_jxl.cpython-314-x86_64-linux-gnu.so`)
- [ ] `renpy` (`share/renpy/lib/py3-linux-x86_64/librenpython.so`)
- [ ] `rr` (`bin/.rr-wrapped`)
- [ ] `tdf` (`bin/tdf`)
- [ ] `tev` (`bin/tev`)
- [x] `uefitool` (`bin/.uefiextract-wrapped`) https://github.com/NixOS/nixpkgs/pull/578650
- [ ] `vsce` (`…/bin/vsce-sign`)

### Brotli decoder present, patch status unknown

Confirmed the presence of the Brotli dictionary but I was not able to match the decoder error-string table. Making it hard to confirm the presence (or not) of google/brotli@0ed4268a.

- [ ] `_4d-minesweeper`: `bin/4d-minesweeper`
- [ ] `a-keys-path`: `share/a-keys-path/a-keys-path`
- [ ] `aonsoku`: `…/x64/7za`
- [ ] `athas`: `libexec/libcef.so`
- [ ] `autopsy`: `bin/autopsy-mcp-stdio.exe`
- [ ] `bentopdf`: `assets/editcore-Uyyxl379.wasm`
- [ ] `bitfocus-companion`: `share/bitfocus-companion/node_modules/7zip-bin/mac/x64/7za` (+1 more)
- [ ] `brave`: `opt/brave.com/brave/brave`
- [ ] `brave-origin`: `opt/brave.com/brave-origin/brave`
- [ ] `cef-binary`: `Release/libcef.so`
- [ ] `certdump`: `lib/certdump/libSystem.IO.Compression.Native.a` (+1 more)
- [ ] `chromedriver`: `bin/chromedriver`
- [ ] `clickhouse-lts`: `bin/clickhouse`
- [ ] `clickhouse`: `bin/clickhouse`
- [ ] `codex-security`: `…/canvas-darwin-arm64/skia.darwin-arm64.node` (+9 more)
- [ ] `dart`: `bin/resources/devtools/canvaskit/canvaskit.wasm` (+4 more)
- [ ] `dart-bin`: `bin/resources/devtools/canvaskit/canvaskit.wasm` (+4 more)
- [ ] `decktape`: `…/woff2/woff2.wasm`
- [ ] `deezer-enhanced`: `lib/deezer-enhanced/deezer-enhanced`
- [ ] `discourse`: `…/js/jxl_dec-ec63vg9w.digested.wasm`
- [ ] `discourseAllPlugins`: `…/js/jxl_dec-ec63vg9w.digested.wasm`
- [ ] `dl-librescore`: `…/webmscore/webmscore.lib.mem.wasm`
- [ ] `documenso`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node` (+1 more)
- [ ] `dotnet-repl`: `…/linux-arm64/node` (+3 more)
- [ ] `dotnetCorePackages.dotnet_8.vmr`: `…/tools/crossgen2` (+17 more)
- [ ] `electron-chromedriver_39`: `bin/chromedriver`
- [ ] `electron-chromedriver_40`: `bin/chromedriver`
- [ ] `electron-chromedriver_41`: `bin/chromedriver`
- [ ] `electron-chromedriver_42`: `bin/chromedriver`
- [ ] `electron-chromedriver`: `bin/chromedriver`
- [ ] `electron-chromedriver_44`: `bin/chromedriver`
- [ ] `emuflight-configurator`: `share/emuflight-configurator/lib/libnode.so` (+1 more)
- [ ] `envoy-bin`: `bin/envoy`
- [ ] `filen-desktop`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node` (+1 more)
- [ ] `fluffychat-web`: `canvaskit/canvaskit.wasm` (+4 more)
- [ ] `godot3-export-templates`: `share/godot/templates/3.6.3.stable/linux_x11_64_release`
- [ ] `godot3-mono-export-templates`: `…/lib/libmono-native.so` (+1 more)
- [ ] `godot3-mono-server`: `bin/data.mono.server.64.release/Mono/lib/libmono-native.so` (+1 more)
- [ ] `godot3-server`: `bin/godot3-server`
- [ ] `goupile`: `bin/goupile`
- [ ] `igir`: `…/darwin-arm64/node.node` (+6 more)
- [ ] `jetbrains.jcef`: `cef_server/libcef.so`
- [ ] `jetbrains.jcef-21`: `cef_server/libcef.so`
- [ ] `jellyfin-web`: `share/jellyfin-web/libraries/subtitles-octopus-worker.wasm`
- [ ] `jetbrains.jdk-21`: `lib/openjdk/lib/libcef.so`
- [ ] `jetbrains.jdk`: `lib/openjdk/lib/libcef.so`
- [ ] `julia_111`: `libexec/julia/7z`
- [ ] `julia-lts`: `libexec/julia/7z`
- [ ] `julia_111-bin`: `libexec/julia/7z`
- [ ] `karakeep`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node`
- [ ] `keybase-gui`: `share/keybase/Keybase`
- [ ] `lasuite-docs-collaboration-server`: `…/canvas-android-arm64/skia.android-arm64.node` (+31 more)
- [ ] `librechat`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node` (+1 more)
- [ ] `linux-wallpaperengine`: `share/linux-wallpaperengine/libcef.so`
- [ ] `lorien`: `share/lorien/lorien`
- [ ] `mermaid-cli`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node` (+1 more)
- [x] `dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-x64`: `…/tools/crossgen2` https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-x64`: `…/native/singlefilehost` https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-x64`: `…/native/singlefilehost` https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-x64`: `…/native/libSystem.IO.Compression.Native.so` https://github.com/NixOS/nixpkgs/pull/579247
- [x] `dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-x64`: `…/native/libSystem.IO.Compression.Native.so` https://github.com/NixOS/nixpkgs/pull/579247
- [ ] `miktex`: `bin/miktex-dvisvgm`
- [ ] `misskey`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node`
- [ ] `mono`: `lib/libmono-native.a` (+1 more)
- [x] `mullvad-browser`: `share/mullvad-browser/libxul.so` https://github.com/NixOS/nixpkgs/pull/580503
- [ ] `oh-my-git`: `share/oh-my-git/oh-my-git`
- [ ] `ombi`: `share/ombi-4.47.1/Ombi`
- [ ] `p7zip`: `lib/p7zip/7z.so` (+1 more)
- [ ] `papra`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node`
- [ ] `picgo`: `…/x64/7za`
- [ ] `piliplus`: `app/piliplus/lib/libapp.so`
- [ ] `pinokio`: `…/x64/7za`
- [ ] `potreeconverter`: `bin/.PotreeConverter-wrapped`
- [ ] `proxypin`: `app/proxypin/lib/libapp.so`
- [ ] `python313Packages.brotlipy`: `lib/python3.13/site-packages/brotli/_brotli.abi3.so`
- [ ] `python313Packages.extractcode-7z`: `lib/python3.13/site-packages/extractcode_7z/bin/7z.so`
- [ ] `python313Packages.kaleido`: `lib/python3.13/site-packages/kaleido/executable/bin/kaleido`
- [ ] `python313Packages.tensorstore`: `…/tensorstore/_tensorstore.cpython-313-x86_64-linux-gnu.so`
- [ ] `python314Packages.brotlipy`: `lib/python3.14/site-packages/brotli/_brotli.abi3.so`
- [ ] `python314Packages.extractcode-7z`: `lib/python3.14/site-packages/extractcode_7z/bin/7z.so`
- [ ] `python314Packages.kaleido`: `lib/python3.14/site-packages/kaleido/executable/bin/kaleido`
- [ ] `python314Packages.tensorstore`: `…/tensorstore/_tensorstore.cpython-314-x86_64-linux-gnu.so`
- [ ] `qbittorrent-cli`: `lib/qbittorrent-cli/libSystem.IO.Compression.Native.so`
- [ ] `qt6.qtwebengine`: `lib/libQt6WebEngineCore.so.6.11.2` (+1 more)
- [ ] `r2modman`: `share/r2modman/macos_proxy` (+1 more)
- [ ] `readarr`: `…/Readarr.Update/libSystem.IO.Compression.Native.so` (+1 more)
- [ ] `rigsofrods-bin`: `share/rigsofrods/lib/libMyGUIEngine.so` (+3 more)
- [ ] `dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost`: `…/native/singlefilehost`
- [ ] `dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost`: `…/native/singlefilehost`
- [ ] `seamonkey`: `lib/seamonkey/libxul.so`
- [ ] `session-desktop`: `…/x64/7za`
- [ ] `simple-live-app`: `app/simple-live-app/lib/libapp.so`
- [ ] `sitespeed-io`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node` (+1 more)
- [ ] `sql-studio`: `bin/sql-studio`
- [ ] `suricata`: `bin/suricata`
- [ ] `sylk`: `node_modules/7zip-bin/mac/x64/7za` (+1 more)
- [ ] `tailwindcss`: `bin/tailwindcss`
- [ ] `tailwindcss_4`: `bin/.tailwindcss-wrapped`
- [x] `tor-browser`: `share/tor-browser/libxul.so` https://github.com/NixOS/nixpkgs/pull/580503
- [ ] `torrentstream`: `lib/torrentstream/TorrentStream`
- [ ] `undetected-chromedriver`: `bin/undetected-chromedriver`
- [ ] `vivliostyle`: `…/canvas-linux-x64-gnu/skia.linux-x64-gnu.node`
- [ ] `vscode-extensions.contextmapper.context-mapper-vscode-extension`: `…/bin/vsce-sign` (+1 more)
- [ ] `vscode-extensions.kilocode.kilo-code`: `share/vscode/extensions/kilocode.Kilo-Code/bin/kilo`
- [ ] `vultisig-cli`: `lib/vultisig-cli/node_modules/7zip-bin/mac/x64/7za`
- [x] `wasabiwallet`: `opt/wasabiwallet/libSystem.IO.Compression.Native.so` https://github.com/NixOS/nixpkgs/issues/574796
- [x] `waypaper-engine`: `…/x64/7za` https://github.com/NixOS/nixpkgs/issues/582632
- [ ] `whisparr`: `share/whisparr-2.0.0.2151/libSystem.IO.Compression.Native.so`
- [ ] `yarg`: `share/yarg/MonoBleedingEdge/x86_64/libmono-native.so`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578375
