From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] streamlink: 7.5.0 -> 8.4.0
Date: Mon, 01 Jun 2026 09:22:24 +0000
Message-ID: <519107.r4399958986@nixpkgs.nixlore.dev>
In-Reply-To: <519107@nixpkgs.nixlore.dev>
References: <519107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519107#pullrequestreview-4399958986
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine.

Of the mentioned BC changes in the 8.0.0 release notes, 2 do not have an impact on Nix users, the last one is intertwined with the security fix itself. It seems reasonable for a backport.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519107`
Commit: `3b13be97f5c7c6f2dd249349f384e65205ad05e5`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- streamlink
- streamlink-twitch-gui-bin
- wtwitch

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
