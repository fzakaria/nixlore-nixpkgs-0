From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 4.0.12 -> 4.0.21; binaryen: 124 -> 125
Date: Fri, 05 Dec 2025 02:37:49 +0000
Message-ID: <467871.c3615075412@nixpkgs.nixlore.dev>
In-Reply-To: <467871@nixpkgs.nixlore.dev>
References: <467871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467871#issuecomment-3615075412
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467871`
Commit: `5f9599e05cb87b4f85b9d06d6f2a76e1aef9c183`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun
- rerun.dev
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tuliprox

  :white_check_mark: 43 packages built:

- binaryen
- emscripten
- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- fluffychat-web
- fluffychat-web.pubcache
- go-away
- guitarix
- idmail
- immich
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
- mooSpace
- ocamlPackages.wasm_of_ocaml-compiler
- open-music-kontrollers.mephisto
- pagefind
- stalwart-mail-webadmin
- tambura
- tinygo
- tpsecore
- vlang

---

Error logs: `x86_64-linux`

rerun
<pre>cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/rerun_c-50729ccd200228b9.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/rerun_c-50729ccd200228b9.d&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_view_graph-17788e19782774d7.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_view_graph-17788e19782774d7.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_chunk_store_ui-bbd64c7372a9e636.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_chunk_store_ui-bbd64c7372a9e636.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_component_fallbacks-420b9e072e4c5c5a.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_component_fallbacks-420b9e072e4c5c5a.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_view_time_series-4ac0ecd023fa607e.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_view_time_series-4ac0ecd023fa607e.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_view_spatial-e88d2e2a9f171028.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_view_spatial-e88d2e2a9f171028.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/re_viewer.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/re_viewer.d&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/librerun_c-50729ccd200228b9.a&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/librerun_c-50729ccd200228b9.a&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_viewer.so&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_viewer.so&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/libre_viewer.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/libre_viewer.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/rerun-b757ce974f7beba9.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/rerun-b757ce974f7beba9.d&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/librerun-b757ce974f7beba9.rmeta&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/librerun-b757ce974f7beba9.rmeta&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/librerun-b757ce974f7beba9.rlib&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/librerun-b757ce974f7beba9.rlib&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/rerun_audit_data.o&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/rerun_audit_data.o&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/rerun-a2a8da5eb8d22ae4.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/rerun-a2a8da5eb8d22ae4.d&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/deps/rerun-a2a8da5eb8d22ae4&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/deps/rerun-a2a8da5eb8d22ae4&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/librerun_c.a&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/librerun_c.a&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/librerun_c.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/librerun_c.d&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/rerun&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/rerun&#x27;: No space left on device
cp: error copying &#x27;target/x86_64-unknown-linux-gnu/release/rerun.d&#x27; to &#x27;target/x86_64-unknown-linux-gnu/release-tmp/rerun.d&#x27;: No space left on device</pre>

teleport
<pre>github.com/gravitational/teleport/lib/integrations/awsoidc/deployserviceconfig: write /build/go-build2151655074/b2834/importcfg: no space left on device
github.com/gravitational/teleport/lib/ui: write /build/go-build2151655074/b2835/importcfg: no space left on device
github.com/gravitational/teleport/lib/usagereporter/web: write /build/go-build2151655074/b2836/importcfg: no space left on device
github.com/gravitational/teleport/lib/utils/diagnostics/latency: write /build/go-build2151655074/b2837/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/app: write /build/go-build2151655074/b2838/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/desktop: write /build/go-build2151655074/b2839/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/scripts: write /build/go-build2151655074/b2840/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/terminal: write /build/go-build2151655074/b2841/importcfg: no space left on device
github.com/gravitational/teleport/lib/usertasks: write /build/go-build2151655074/b2843/importcfg: no space left on device
golang.org/x/crypto/acme/autocert: write /build/go-build2151655074/b2844/importcfg: no space left on device
# go.mongodb.org/mongo-driver/x/mongo/driver/topology
compile: writing output: write $WORK/b2676/_pkg_.a: no space left on device
# github.com/goccy/go-json/internal/encoder
compile: writing output: write $WORK/b2686/_pkg_.a: no space left on device
# github.com/goccy/go-json/internal/decoder
compile: writing output: write $WORK/b2683/_pkg_.a: no space left on device
# github.com/gravitational/teleport/lib/auth
compile: writing output: write $WORK/b511/_pkg_.a: no space left on device
# github.com/ClickHouse/clickhouse-go/v2/lib/column
compile: writing output: write $WORK/b2648/_pkg_.a: no space left on device</pre>

teleport_17
<pre>github.com/gravitational/teleport/lib/integrations/awsoidc/deployserviceconfig: write /build/go-build2947047927/b2808/importcfg: no space left on device
github.com/gravitational/teleport/lib/ui: write /build/go-build2947047927/b2809/importcfg: no space left on device
github.com/gravitational/teleport/lib/usagereporter/web: write /build/go-build2947047927/b2810/importcfg: no space left on device
github.com/gravitational/teleport/lib/utils/diagnostics/latency: write /build/go-build2947047927/b2811/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/app: write /build/go-build2947047927/b2812/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/desktop: write /build/go-build2947047927/b2813/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/scripts: write /build/go-build2947047927/b2814/importcfg: no space left on device
github.com/gravitational/teleport/lib/web/terminal: write /build/go-build2947047927/b2815/importcfg: no space left on device
github.com/gravitational/teleport/lib/usertasks: write /build/go-build2947047927/b2817/importcfg: no space left on device
golang.org/x/crypto/acme/autocert: write /build/go-build2947047927/b2818/importcfg: no space left on device
# github.com/go-mysql-org/go-mysql/client
compile: writing output: write $WORK/b2626/_pkg_.a: no space left on device
# github.com/goccy/go-json/internal/decoder
compile: writing output: write $WORK/b2646/_pkg_.a: no space left on device
# github.com/gravitational/teleport/lib/kube/proxy
compile: writing output: write $WORK/b2429/_pkg_.a: no space left on device
# github.com/aws/aws-sdk-go/service/sagemaker
compile: writing output: write $WORK/b2543/_pkg_.a: no space left on device
# github.com/ClickHouse/ch-go/proto
compile: writing output: write $WORK/b2589/_pkg_.a: no space left on device</pre>

tuliprox
<pre>  |
  = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 1m 26s
2025-12-05T02:37:47.683222Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-bindgen
    3: couldn&#x27;t find the required version (0.2.105) of the application wasm-bindgen (found: 0.2.104), unable to download in offline mode
2025-12-05T02:37:47.683789Z ERROR error from build pipeline</pre>
