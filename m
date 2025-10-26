From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.59.0 -> 0.60.3
Date: Sun, 26 Oct 2025 09:47:18 +0000
Message-ID: <455734.r3380827424@nixpkgs.nixlore.dev>
In-Reply-To: <455734@nixpkgs.nixlore.dev>
References: <455734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455734#pullrequestreview-3380827424
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ponyc builds and can compile one of my projects.
Seems like only LLVM builds in parallel, looking at `btop` during the build. My dual 2nd gen EPYCs totalling 32 threads @ 3.2GHz took 19m25s for the build. Compilation of ponyc itself and testing seemed to only be single-threaded.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455734`
Commit: `77b21ceee59da541a4ad1b8b1b49abaa4c16427a`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pony-corral
- ponyc

Reviewed-by: LordMZTE <LordMZTE@users.noreply.github.com>
