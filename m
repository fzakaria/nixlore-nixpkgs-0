From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ecwolf: 1.4.1 -> 1.4.2
Date: Mon, 08 Dec 2025 12:02:57 +0000
Message-ID: <468952.r3551700708@nixpkgs.nixlore.dev>
In-Reply-To: <468952@nixpkgs.nixlore.dev>
References: <468952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468952#pullrequestreview-3551700708
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/9adacd99a44d193e4f10001a4554e9698194bd30/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

[The patch notes for version 1.4.2 of ECWolf indicate that its a patch version that only contains fixes.](https://maniacsvault.net/ecwolf/wiki/Version_history#2025) This means that this pull request only contains changes acceptable for release.

Additionally, I tested this pull request on NixOS 25.05. Everything seemed to work fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468952`
Commit: `66323d7c59d5ad48338461724eabcb10b78385c1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ecwolf

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
