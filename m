From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm_11: 11.5.2 -> 11.5.3
Date: Fri, 12 Jun 2026 11:56:37 +0000
Message-ID: <530506.c4691039087@nixpkgs.nixlore.dev>
In-Reply-To: <530506@nixpkgs.nixlore.dev>
References: <530506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530506#issuecomment-4691039087
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530506`
Commit: `e4a234cf4548cab16735d910f7de7b089a58aadb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- qui

  :white_check_mark: 14 packages built:

- authelia
- autobrr
- element-desktop
- element-web (element-web-unwrapped)
- misskey
- openlist
- pnpm
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

---

qui
<pre>{&quot;level&quot;:&quot;info&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:26Z&quot;,&quot;message&quot;:&quot;Database initialized successfully at: /build/TestExecuteCompletionSearch_GazelleSourceSkipsTorznab3441969890/001/completion-gazelle-search.db&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;torrentName&quot;:&quot;test (2026) [FLAC]&quot;,&quot;largestFile&quot;:&quot;01 - track.flac&quot;,&quot;fileContentType&quot;:&quot;music&quot;,&quot;torrentContentType&quot;:&quot;music&quot;,&quot;titleMismatch&quot;:true,&quot;time&quot;:&quot;2026-06-12T11:26:26Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-SEARCH] Largest file looked unrelated, falling back to torrent metadata for content detection&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;forceRecheck&quot;:true,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Queuing torrent for recheck resume&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;newhash&quot;,&quot;threshold&quot;:1,&quot;pendingCount&quot;:2,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Added torrent to recheck resume queue&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.BluRay.1080p&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.1080p.BluRay.x264-GROUP&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;trace&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;attempt&quot;:3,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Torrent files not yet available, retrying&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Could not get torrent files after retries, using expected source files&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;forceRecheck&quot;:true,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Queuing torrent for recheck resume&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;newhash&quot;,&quot;threshold&quot;:1,&quot;pendingCount&quot;:2,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Added torrent to recheck resume queue&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;instanceID&quot;:1,&quot;instanceName&quot;:&quot;test-instance&quot;,&quot;torrentName&quot;:&quot;Movie.2024.DVD-GROUP&quot;,&quot;torrentHash&quot;:&quot;newhash&quot;,&quot;matchedHash&quot;:&quot;matchedhash&quot;,&quot;matchType&quot;:&quot;exact&quot;,&quot;baseCategory&quot;:&quot;&quot;,&quot;crossCategory&quot;:&quot;&quot;,&quot;isEpisodeInPack&quot;:false,&quot;hasExtraFiles&quot;:false,&quot;time&quot;:&quot;2026-06-12T11:26:27Z&quot;,&quot;message&quot;:&quot;Successfully added cross-seed torrent&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;sourceSite&quot;:&quot;redacted.sh&quot;,&quot;targetHost&quot;:&quot;orpheus.network&quot;,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:28Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-GAZELLE] No match found&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;instanceID&quot;:1,&quot;hash&quot;:&quot;bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb&quot;,&quot;name&quot;:&quot;test (2026) [FLAC]&quot;,&quot;time&quot;:&quot;2026-06-12T11:26:28Z&quot;,&quot;message&quot;:&quot;[CROSSSEED-COMPLETION] No matches returned for completed torrent&quot;}
FAIL
FAIL	github.com/autobrr/qui/internal/services/crossseed	7.597s
FAIL</pre>
