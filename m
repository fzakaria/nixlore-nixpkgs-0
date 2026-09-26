From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flake-checker: 0.2.13 -> 0.2.14
Date: Sat, 26 Sep 2026 11:05:23 +0000
Message-ID: <567141.r5325710994@nixpkgs.nixlore.dev>
In-Reply-To: <567141@nixpkgs.nixlore.dev>
References: <567141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567141#pullrequestreview-5325710994
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/dc4225f56786d36d05f9d6277944a6223888e9cc/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I took a look at [the changelog for version 0.2.14 of Nix Flake Checker](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.14). There’s only one change in the changelog, and it does not appear to be a breaking change. Therefore, I think that the changes that this pull request make are acceptable for release.

I tested this pull request out on NixOS 26.05.20260920.6d663c0. Nix Flake Checker succeeded when I expected it to, and it gave errors when I expected it to.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567141 --tests`
Commit: `32eb6c68984ce3daa2b505d10ca1bcb4430cfa96`

---
### `x86_64-linux`

  ✅ 1 package built:

- flake-checker

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
