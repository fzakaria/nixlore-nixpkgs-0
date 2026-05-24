From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm: 11.1.2 -> 11.3.0
Date: Sun, 24 May 2026 14:08:38 +0000
Message-ID: <522531.c4528967598@nixpkgs.nixlore.dev>
In-Reply-To: <522531@nixpkgs.nixlore.dev>
References: <522531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522531#issuecomment-4528967598
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522531 -p tests.pnpm -p autobrr -p qui -p bash-language-server -p aonsoku -p vtsls`
Commit: [`1d7401809103923161bf8bde9e18951f5f49ed9e`](https://github.com/NixOS/nixpkgs/commit/1d7401809103923161bf8bde9e18951f5f49ed9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d7401809103923161bf8bde9e18951f5f49ed9e..pull/522531/head))
Merge: [`f0e780b0327cb165ca8cdf082697a6c25f93d9b9`](https://github.com/NixOS/nixpkgs/commit/f0e780b0327cb165ca8cdf082697a6c25f93d9b9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/26361628226

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522531-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/rhfm29z9a1l6n8s8wwpf28xpdznfpwma-aonsoku-0.14.0 \
  /nix/store/c3h30g3qrjvy6pzlm74vlkicl51c2c8h-autobrr-1.79.0 \
  /nix/store/lj1ss4sly9yw4afcvxnkd2hxbgx722ig-bash-language-server-5.6.0 \
  /nix/store/r9slvmhx4pv47dm0qq6hwlvkmpzcqm7d-qui-1.19.0 \
  /nix/store/7d7ycdyns84q5k961cm4sncv6zv8ys58-pnpm-empty-lockfile \
  /nix/store/8cqa215w6rx9z99yllr64l0y22fxsp48-pnpm-fixup-state-db-test-salted-8fq27c16qh21 \
  /nix/store/v21skdgwagpsvdd9wkd0f6z0z1h6dbds-pnpm-test-11.3.0 \
  /nix/store/pvb9y3p6fczkjhq1sri2v519v9jqpij9-pnpm-test-11.3.0 \
  /nix/store/1piwwf1sm84csgck813s7m4rwhc0ipx3-vtsls-0.2.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522531-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/nsf9s3dqj6891pmg3zxjqp39hr7kz581-aonsoku-0.14.0 \
  /nix/store/zf9csihpb1bfqagpcq9f8rr3agbz6sa2-autobrr-1.79.0 \
  /nix/store/l5q1s4s4ksxkzg6gfm9d7421z0l84qiy-bash-language-server-5.6.0 \
  /nix/store/kjbj3s9jmqsc0a5ahv33zn9xvgzri845-qui-1.19.0 \
  /nix/store/wpmsqw8l7jnadbv2qx9vrwz40wl49by9-pnpm-empty-lockfile \
  /nix/store/a6xnmnl13wal70i17mdp5qd9z6ds02fn-pnpm-fixup-state-db-test-salted-74ay2yl0a0za \
  /nix/store/90b2d1hsd07ns304ir2g8m0lycf3840z-pnpm-test-11.3.0 \
  /nix/store/w5xcb0bynnjhf8f6324w9qvd3i4k3bmq-pnpm-test-11.3.0 \
  /nix/store/anqf3k069ymimv86zq67ggsxcmlr9z4s-vtsls-0.2.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522531-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/dv7yvbki5kg5x7zzijakby3rw67jvlwq-aonsoku-0.14.0 \
  /nix/store/n0va69g5b7x2rnrwwgmmwnvm01gakcsf-bash-language-server-5.6.0 \
  /nix/store/57pb15p9jg9lzg4r9wsjrs7c05pgs7ab-pnpm-empty-lockfile \
  /nix/store/qjy47r97ih84w1anr0kqqc98mv74w961-pnpm-fixup-state-db-test-salted-c3hcp2pc1i75 \
  /nix/store/0r7xr9v5fmvlz322gmnxvif9yhvhrvmp-vtsls-0.2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522531-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/fpk25syqk4pfsk4qxpdl7kb4dwlz0zw2-bash-language-server-5.6.0 \
  /nix/store/cp69vv2ywvcq3si9n6x7nhyz7qpiq6d2-pnpm-empty-lockfile \
  /nix/store/hdv05k7nm5082l15yimy50ikpy74y1ly-pnpm-fixup-state-db-test-salted-qvbpl7sfw0yn \
  /nix/store/ajk3r5zbzrcipkmxnj1m1bxk1hv46q1y-vtsls-0.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- aonsoku
- autobrr
- bash-language-server
- qui
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- vtsls

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aonsoku
- autobrr
- bash-language-server
- qui
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- vtsls

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- autobrr
- qui
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 5 packages built:

- aonsoku
- bash-language-server
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- vtsls

---

Error logs: `x86_64-darwin`

qui
<pre>{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[],&quot;globalTarget&quot;:true,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[2,1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[],&quot;globalTarget&quot;:true,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;forceRecheck&quot;:true,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;Queuing torrent for recheck resume&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;newhash&quot;,&quot;threshold&quot;:1,&quot;pendingCount&quot;:2,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;Added torrent to recheck resume queue&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.BluRay.1080p&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-05-24T13:12:06Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
FAIL
FAIL	github.com/autobrr/qui/internal/services/crossseed	26.645s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- aonsoku
- autobrr
- qui
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 4 packages built:

- bash-language-server
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- vtsls

---

Error logs: `aarch64-darwin`

aonsoku
<pre>out/renderer/assets/audio-context-CkGCBA3m.js              85.58 kB
out/renderer/assets/forms-91_yhncr.js                      87.39 kB
out/renderer/assets/tanstack-CuYbeoaE.js                  102.85 kB
out/renderer/assets/formatters-QK1aBbaP.js                117.93 kB
out/renderer/assets/vendor-dom-BWm1kBX0.js                140.11 kB
out/renderer/assets/base-CwELisJP.js                      141.35 kB
out/renderer/assets/radix-D-u7sK-G.js                     145.32 kB
out/renderer/assets/vendor-Bk4UUSV0.js                    176.73 kB
out/renderer/assets/markdown-BnTxfxQY.js                  327.78 kB
out/renderer/assets/index-qfaC66-1.js                     430.38 kB
out/renderer/assets/hls-DnRts7YG.js                       520.77 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 30.32s
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
 ELIFECYCLE  Command failed.
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 1774: 16989 Abort trap: 6              pnpm run electron:build</pre>

qui
<pre>{&quot;level&quot;:&quot;trace&quot;,&quot;sourceTitle&quot;:&quot;movie.2024.1080p.bluray&quot;,&quot;candidateTitle&quot;:&quot;Movie.2024.1080p.BluRay&quot;,&quot;matched&quot;:true,&quot;reason&quot;:&quot;matched&quot;,&quot;findIndividualEpisodes&quot;:false,&quot;sourceRelease&quot;:{&quot;type&quot;:&quot;movie&quot;,&quot;title&quot;:&quot;movie&quot;,&quot;year&quot;:2024,&quot;source&quot;:&quot;BluRay&quot;,&quot;resolution&quot;:&quot;1080p&quot;},&quot;candidateRelease&quot;:{&quot;type&quot;:&quot;movie&quot;,&quot;title&quot;:&quot;Movie&quot;,&quot;year&quot;:2024,&quot;source&quot;:&quot;BluRay&quot;,&quot;resolution&quot;:&quot;1080p&quot;},&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;crossseed: release metadata candidate evaluated&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;sourceTitle&quot;:&quot;Movie.2024&quot;,&quot;candidateTitle&quot;:&quot;Movie.2024&quot;,&quot;matched&quot;:true,&quot;reason&quot;:&quot;matched&quot;,&quot;findIndividualEpisodes&quot;:false,&quot;sourceRelease&quot;:{&quot;type&quot;:&quot;music&quot;,&quot;title&quot;:&quot;Movie&quot;,&quot;year&quot;:2024},&quot;candidateRelease&quot;:{&quot;type&quot;:&quot;music&quot;,&quot;title&quot;:&quot;Movie&quot;,&quot;year&quot;:2024},&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;crossseed: release metadata candidate evaluated&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;targetInstanceIDs&quot;:[1],&quot;globalTarget&quot;:false,&quot;success&quot;:true,&quot;resultCount&quot;:0,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;AutobrrApply completed cross-seed request&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:2,&quot;time&quot;:&quot;2026-05-24T12:56:06Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;sourceSite&quot;:&quot;redacted.sh&quot;,&quot;targetHost&quot;:&quot;orpheus.network&quot;,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;time&quot;:&quot;2026-05-24T12:56:07Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-GAZELLE] No match found&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;name&quot;:&quot;test (2026) [FLAC]&quot;,&quot;time&quot;:&quot;2026-05-24T12:56:07Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-COMPLETION] No matches returned for completed torrent&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-05-24T12:56:07Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-05-24T12:56:07Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.1080p.BluRay.x264-GROUP&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-05-24T12:56:07Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
FAIL
FAIL	github.com/autobrr/qui/internal/services/crossseed	5.095s
FAIL</pre>
