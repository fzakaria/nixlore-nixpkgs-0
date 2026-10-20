From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 132 -> 133
Date: Tue, 20 Oct 2026 18:05:26 +0000
Message-ID: <576020.c6297710932@nixpkgs.nixlore.dev>
In-Reply-To: <576020@nixpkgs.nixlore.dev>
References: <576020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576020#issuecomment-6297710932
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576020`
Commit: `be6bd50153a6efea9cc5451c0a41388f5e13e047`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tuliprox

  :white_check_mark: 58 packages built:

- binaryen
- emscripten
- ente-desktop
- ente-web
- extism-js
- faust (faust2)
- faust-benchmark-tools
- faust-physicalmodeling
- faust2alqt
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faust2sndfile
- faustlive
- fluffychat-web
- fluffychat-web.pubcache
- go-away
- graphite
- idmail
- immich
- ironcalc
- kapitonov-plugins-pack
- lldap
- lldap-cli
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- moospace
- ocamlPackages.wasm_of_ocaml-compiler (ocamlPackages_latest.wasm_of_ocaml-compiler)
- open-music-kontrollers.mephisto
- pagefind
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python314Packages.rerun-sdk
- python314Packages.rerun-sdk.dist
- rauthy
- rerun
- rerun.dev
- stalwart-webadmin
- tambura
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- tetrio-plus
- tinygo
- tpsecore
- vlang

---

Error logs: `x86_64-linux`

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 4m 32s
[parse exception: duplicate export name (at 0:23270)]
Fatal: error parsing wasm (try --debug for more info)
2026-10-20T17:04:28.409473Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/fh17vmid459yaw9k71fgqlww55ns56bh-binaryen-133/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-42de3aa8fd41a9a9_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-10-20T17:04:28.409777Z ERROR error from build pipeline</pre>
