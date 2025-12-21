From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 8.0.0 -> 8.1.0
Date: Sun, 21 Dec 2025 18:45:16 +0000
Message-ID: <472138.r3601905086@nixpkgs.nixlore.dev>
In-Reply-To: <472138@nixpkgs.nixlore.dev>
References: <472138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472138#pullrequestreview-3601905086
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream dropped the zstandard requirement from urllib3 for Pythons 3.14 and up, but we can probably just do that in the nixpkgs urllib3 package, since on those Pythons, urllib3 omits the zstandard dependency and uses Python's standard library for zstd support.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `dba748dfc009194b95157e937f89b6d864c2440c`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- streamlink
- streamlink-twitch-gui-bin
- streamlink.dist
- wtwitch

Reviewed-by: DeeUnderscore <DeeUnderscore@users.noreply.github.com>
