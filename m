From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binaryen: 131 -> 132
Date: Sun, 23 Aug 2026 20:07:58 +0000
Message-ID: <555748.c5388200557@nixpkgs.nixlore.dev>
In-Reply-To: <555748@nixpkgs.nixlore.dev>
References: <555748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555748#issuecomment-5388200557
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 2ee97130e27b76934123226be679fb4ef07fbf81 → 5355824f4a87bee78f1bd16bf7f5ee4242afcecb

Expand this for a reproducible command.
```sh
npb --base 2ee97130e27b76934123226be679fb4ef07fbf81 --head ab9b9ebd4c1e5e4e375f602ad6b24b794cfa5661 --patch ab9b9ebd4c1e5e4e375f602ad6b24b794cfa5661...5355824f4a87bee78f1bd16bf7f5ee4242afcecb -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `emscriptenPackages.zlib`
- `tuliprox`

🚫 → 🚫 · 7 packages
- `emscriptenPackages.json_c`
- `emscriptenPackages.libxml2.tests.cmake-config`
- `emscriptenPackages.libxml2.tests.pkg-config`
- `emscriptenPackages.libxml2`
- `emscriptenPackages.xmlmirror`
- `emscriptenPackages.zlib.tests.pkg-config`
- `tuliprox.tests.tuliprox`

✅ → ✅ · 81 packages (68 unique)
- `binaryen`
- `emscripten` = `binaryen.tests.emscripten`
- `ente-desktop`
- `ente-web.tests.ente`
- `ente-web`
- `extism-js.tests.simple-js`
- `extism-js`
- `faust-benchmark-tools`
- `faust-physicalmodeling`
- `faust2alqt`
- `faust2csound`
- `faust2firefox`
- `faust2jack`
- `faust2jackrust`
- `faust2jaqt`
- `faust2ladspa`
- `faust2lv2`
- `faust2sc`
- `faust2sndfile`
- `faust` = `faust2`
- `faustlive`
- `fluffychat-web`
- `go-away`
- `graphite`
- `idmail`
- `immich.tests.immich-vectorchord-reindex`
- `immich.tests.immich`
- `immich`
- `ironcalc.tests.frontend`
- `ironcalc.tests.wasm`
- `ironcalc.tests.widget`
- `ironcalc.tests.wrapper`
- `ironcalc`
- `kapitonov-plugins-pack`
- `lldap-cli`
- `lldap.tests.lldap`
- `lldap`
- `magnetophonDSP.CharacterCompressor`
- `magnetophonDSP.CompBus`
- `magnetophonDSP.ConstantDetuneChorus`
- `magnetophonDSP.LazyLimiter`
- `magnetophonDSP.MBdistortion`
- `magnetophonDSP.RhythmDelay`
- `magnetophonDSP.VoiceOfFaust`
- `magnetophonDSP.faustCompressors`
- `magnetophonDSP.pluginUtils`
- `magnetophonDSP.shelfMultiBand`
- `moospace`
- `ocamlPackages.wasm_of_ocaml-compiler`
- `ocamlPackages_latest.wasm_of_ocaml-compiler`
- `open-music-kontrollers.mephisto`
- `pagefind.tests.non-extended`
- `pagefind` = `pagefind.tests.extended`
- `python313Packages.rerun-sdk`
- `rauthy`
- `rerun.tests.rerun-sdk` = `python314Packages.rerun-sdk`
- `rerun`
- `stalwart-webadmin`
- `tambura`
- `teleport.tests.basic_17` = `teleport_17.tests.basic_17` = `teleport_18.tests.basic_17`
- `teleport.tests.basic_18` = `teleport_17.tests.basic_18` = `teleport_18.tests.basic_18`
- `teleport.tests.minimal_17` = `teleport_17.tests.minimal_17` = `teleport_18.tests.minimal_17`
- `teleport.tests.minimal_18` = `teleport_17.tests.minimal_18` = `teleport_18.tests.minimal_18`
- `teleport_17`
- `teleport` = `teleport_18`
- `tinygo`
- `tpsecore`
- `vlang`

### `aarch64-linux`

❌ → ❌ · 2 packages
- `emscriptenPackages.zlib`
- `tuliprox`

🚫 → 🚫 · 7 packages
- `emscriptenPackages.json_c`
- `emscriptenPackages.libxml2.tests.cmake-config`
- `emscriptenPackages.libxml2.tests.pkg-config`
- `emscriptenPackages.libxml2`
- `emscriptenPackages.xmlmirror`
- `emscriptenPackages.zlib.tests.pkg-config`
- `tuliprox.tests.tuliprox`

✅ → ✅ · 74 packages (61 unique)
- `binaryen`
- `emscripten` = `binaryen.tests.emscripten`
- `ente-desktop`
- `ente-web.tests.ente`
- `ente-web`
- `extism-js.tests.simple-js`
- `extism-js`
- `faust-benchmark-tools`
- `faust-physicalmodeling`
- `faust2alqt`
- `faust2csound`
- `faust2firefox`
- `faust2jack`
- `faust2jackrust`
- `faust2jaqt`
- `faust2ladspa`
- `faust2lv2`
- `faust2sc`
- `faust2sndfile`
- `faust` = `faust2`
- `faustlive`
- `go-away`
- `graphite`
- `idmail`
- `immich.tests.immich-vectorchord-reindex`
- `immich.tests.immich`
- `immich`
- `kapitonov-plugins-pack`
- `lldap-cli`
- `lldap.tests.lldap`
- `lldap`
- `magnetophonDSP.CharacterCompressor`
- `magnetophonDSP.CompBus`
- `magnetophonDSP.ConstantDetuneChorus`
- `magnetophonDSP.LazyLimiter`
- `magnetophonDSP.MBdistortion`
- `magnetophonDSP.RhythmDelay`
- `magnetophonDSP.faustCompressors`
- `magnetophonDSP.pluginUtils`
- `magnetophonDSP.shelfMultiBand`
- `moospace`
- `ocamlPackages.wasm_of_ocaml-compiler`
- `ocamlPackages_latest.wasm_of_ocaml-compiler`
- `open-music-kontrollers.mephisto`
- `pagefind.tests.non-extended`
- `pagefind` = `pagefind.tests.extended`
- `python313Packages.rerun-sdk`
- `rauthy`
- `rerun.tests.rerun-sdk` = `python314Packages.rerun-sdk`
- `rerun`
- `stalwart-webadmin`
- `tambura`
- `teleport.tests.basic_17` = `teleport_17.tests.basic_17` = `teleport_18.tests.basic_17`
- `teleport.tests.basic_18` = `teleport_17.tests.basic_18` = `teleport_18.tests.basic_18`
- `teleport.tests.minimal_17` = `teleport_17.tests.minimal_17` = `teleport_18.tests.minimal_17`
- `teleport.tests.minimal_18` = `teleport_17.tests.minimal_18` = `teleport_18.tests.minimal_18`
- `teleport_17`
- `teleport` = `teleport_18`
- `tinygo`
- `tpsecore`
- `vlang`

### `aarch64-darwin`

❌ → ❌ · 2 packages
- `emscriptenPackages.zlib`
- `tuliprox`

🚫 → 🚫 · 7 packages
- `emscriptenPackages.json_c`
- `emscriptenPackages.libxml2.tests.cmake-config`
- `emscriptenPackages.libxml2.tests.pkg-config`
- `emscriptenPackages.libxml2`
- `emscriptenPackages.xmlmirror`
- `emscriptenPackages.zlib.tests.pkg-config`
- `tuliprox.tests.tuliprox`

✅ → ✅ · 31 packages (26 unique)
- `binaryen`
- `emscripten` = `binaryen.tests.emscripten`
- `ente-desktop`
- `ente-web`
- `faust-benchmark-tools`
- `faust2firefox`
- `faust2jackrust`
- `faust2ladspa`
- `faust2lv2`
- `faust2sndfile`
- `faust` = `faust2`
- `go-away`
- `idmail`
- `ocamlPackages.wasm_of_ocaml-compiler`
- `ocamlPackages_latest.wasm_of_ocaml-compiler`
- `pagefind.tests.non-extended`
- `pagefind` = `pagefind.tests.extended`
- `python313Packages.rerun-sdk`
- `rauthy`
- `rerun.tests.rerun-sdk` = `python314Packages.rerun-sdk`
- `rerun`
- `stalwart-webadmin`
- `teleport_17`
- `teleport` = `teleport_18`
- `tinygo`
- `vlang`

❔ → ❔ · 13 packages (5 unique)
- `ente-web.tests.ente`
- `teleport.tests.basic_17` = `teleport_17.tests.basic_17` = `teleport_18.tests.basic_17`
- `teleport.tests.basic_18` = `teleport_17.tests.basic_18` = `teleport_18.tests.basic_18`
- `teleport.tests.minimal_17` = `teleport_17.tests.minimal_17` = `teleport_18.tests.minimal_17`
- `teleport.tests.minimal_18` = `teleport_17.tests.minimal_18` = `teleport_18.tests.minimal_18`
