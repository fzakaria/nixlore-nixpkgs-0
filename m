From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm: 11.1.2 -> 11.3.0
Date: Sun, 24 May 2026 16:37:10 +0000
Message-ID: <522531.c4529360502@nixpkgs.nixlore.dev>
In-Reply-To: <522531@nixpkgs.nixlore.dev>
References: <522531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522531#issuecomment-4529360502
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522531 --package aonsoku --package pnpm.tests --package qui --package autobrr`
Commit: `1d7401809103923161bf8bde9e18951f5f49ed9e`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- autobrr
- qui

  :white_check_mark: 6 packages built:

- aonsoku
- pnpm.tests.pnpm.pnpm-empty-lockfile
- pnpm.tests.pnpm.pnpm-fixup-state-db
- pnpm.tests.pnpm.pnpm_11_v3
- pnpm.tests.pnpm.pnpm_11_v4
- pnpm.tests.version

---

Error logs: `aarch64-darwin`

qui
<pre>{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:2,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:2,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;forceRecheck&quot;:true,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Queuing torrent for recheck resume&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.1080p.BluRay.x264-GROUP&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;newhash&quot;,&quot;threshold&quot;:1,&quot;pendingCount&quot;:2,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Added torrent to recheck resume queue&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.BluRay.1080p&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;forceRecheck&quot;:true,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Queuing torrent for recheck resume&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;newhash&quot;,&quot;threshold&quot;:1,&quot;pendingCount&quot;:2,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Added torrent to recheck resume queue&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.DVD-GROUP&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-05-24T16:35:35Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;sourceSite&quot;:&quot;redacted.sh&quot;,&quot;targetHost&quot;:&quot;orpheus.network&quot;,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;time&quot;:&quot;2026-05-24T16:35:36Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-GAZELLE] No match found&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;name&quot;:&quot;test (2026) [FLAC]&quot;,&quot;time&quot;:&quot;2026-05-24T16:35:36Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-COMPLETION] No matches returned for completed torrent&quot;}
FAIL
FAIL	github.com/autobrr/qui/internal/services/crossseed	5.599s
FAIL</pre>

Also getting `Killed: 9` for autobrr.pnpmDeps:
```
+ eslint-plugin-react-refresh 0.5.2
+ eslint-watch 8.0.0
+ globals 17.5.0
+ ts-node 10.9.2
+ typescript 6.0.3
+ vite 8.0.10
+ vite-plugin-pwa 1.2.0
+ vite-plugin-svgr 5.2.0
/nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1831: 80901 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```
