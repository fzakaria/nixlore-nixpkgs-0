From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binaryen: omit binaryen-unittests in non-cross too
Date: Thu, 30 Jul 2026 21:44:51 +0000
Message-ID: <547287.c5136583854@nixpkgs.nixlore.dev>
In-Reply-To: <547287@nixpkgs.nixlore.dev>
References: <547287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547287#issuecomment-5136583854
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/72ff3daa65418c74e953b26b7dd54e783961d721) · 36230f9449c66b254dd4b7ee86a48ab9de10c9c0 → 2acf70a4e29bf7327a7a0e1630cc562d8d3e6086

Expand this for a reproducible command.
```sh
npb --base 36230f9449c66b254dd4b7ee86a48ab9de10c9c0 --head ea3ed88478f937cc7a9873b3b8825034b911635c --patch ea3ed88478f937cc7a9873b3b8825034b911635c...2acf70a4e29bf7327a7a0e1630cc562d8d3e6086 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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

✅ → ✅ · 82 packages (69 unique)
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
- `faust2alsa`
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

✅ → ✅ · 75 packages (62 unique)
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
- `faust2alsa`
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

❌ → ❌ · 3 packages
- `emscriptenPackages.zlib`
- `stalwart-webadmin`
- `tuliprox`

🚫 → 🚫 · 7 packages
- `emscriptenPackages.json_c`
- `emscriptenPackages.libxml2.tests.cmake-config`
- `emscriptenPackages.libxml2.tests.pkg-config`
- `emscriptenPackages.libxml2`
- `emscriptenPackages.xmlmirror`
- `emscriptenPackages.zlib.tests.pkg-config`
- `tuliprox.tests.tuliprox`

✅ → ✅ · 30 packages (25 unique)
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
