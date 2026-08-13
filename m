From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 15:49:43 +0000
Message-ID: <551948.rc3776874905@nixpkgs.nixlore.dev>
In-Reply-To: <551948.rc3772504803@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev> <551948.rc3772504803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#discussion_r3776874905
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix

Builds ok on `aarch64-darwin` with it \o/.

https://github.com/panchoh/niriga/actions/runs/31715984207/job/94500709494

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `c57cda269b295c0bf5ca885d7075ae001bb0604c`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- scion
- scion-bootstrapper

Jury is still out on `arm64-linux`. Failed on the first run, but I'm going to sample it a little more, also will rebase on top of latest `nixpkgs-unstable`.
