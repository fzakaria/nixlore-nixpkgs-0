From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Tue, 02 Dec 2025 00:25:10 +0000
Message-ID: <465340.c3599564256@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3599564256
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux I'm able to reproduce the SIGABRTs above only on the wrapped output. The unwrapped version works fine.
```console
λ ./results/jellyfin-media-player-x86_64-linux/bin/jellyfinmediaplayer
(plays beautifully)
```
```console
λ ./results/jellyfin-media-player-x86_64-linux/bin/.jellyfinmediaplayer-wrapped
...
Unhandled FatalException: Failed to parse application engine script.
Received signal 6
...
Aborted                    (core dumped) ./results/jellyfin-media-player-x86_64-linux/bin/.jellyfinmediaplayer-wrapped
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465340`
Commit: `f933ee8d7f522df75f16ce8203f2e6c614c41520`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-media-player
