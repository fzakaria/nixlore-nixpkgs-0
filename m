From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flake-checker: 0.2.14 -> 0.2.15
Date: Sun, 04 Oct 2026 15:25:47 +0000
Message-ID: <570174.r5406868627@nixpkgs.nixlore.dev>
In-Reply-To: <570174@nixpkgs.nixlore.dev>
References: <570174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570174#pullrequestreview-5406868627
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/cd712e05c50d6932f01c475ab954ccb5032112b8/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I took a look at [the changelog for version 0.2.15 of Nix Flake Checker](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.15). Two out of the three changes in the changelog appear to be internal changes that (as far as I know) don’t really affect end users. One out of the three changes in the changelog appears to be a new feature that doesn’t break anything. So it looks like the changes in this pull request are acceptable for releases.

I tested this pull request out on NixOS 26.05.20260920.6d663c0. Nix Flake Checker succeeded when I expected it to, and it gave errors when I expected it to.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570174`
Commit: `f0ac253a08b9016f07177bbba112c7030ff3d7ca`

---
### `x86_64-linux`

  ✅ 1 package built:

- flake-checker

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
