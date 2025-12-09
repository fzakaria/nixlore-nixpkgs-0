From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] flake-checker: 0.2.8 -> 0.2.10
Date: Tue, 09 Dec 2025 14:19:32 +0000
Message-ID: <469286.r3557704314@nixpkgs.nixlore.dev>
In-Reply-To: <469286@nixpkgs.nixlore.dev>
References: <469286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469286#pullrequestreview-3557704314
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/bc1e15f507023f15e932d9dfa607cef3e5c9ecd9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

Looking through the patch notes for [version 0.2.9](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.9) and [version 0.2.10](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.10) of Nix Flake Checker, it looks like this is a minor package update with some new functionality (i.e., support for Nixpkgs’s 25.11 branches) and no breaking changes. Therefore, I think that this backport is acceptable for release.

I tested this pull request out on NixOS 25.05, and everything seemed to work fine. `flake-checker` succeeded when I expected it to, and it gave errors when I expected it to.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469286`
Commit: `66076f5511632192460320bbb19dd328a7fc1120`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flake-checker

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
