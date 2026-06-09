From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flake-checker: 0.2.11 -> 0.2.13
Date: Tue, 09 Jun 2026 10:44:36 +0000
Message-ID: <529864.r4457813865@nixpkgs.nixlore.dev>
In-Reply-To: <529864@nixpkgs.nixlore.dev>
References: <529864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529864#pullrequestreview-4457813865
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/872eb0174d0d5a1bc37388ff84eea2bca44b1065/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

Looking through the changelogs [for version 0.2.12](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.12) and [for version 0.2.13](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.13) of Nix Flake Checker, it looks like most of the changes are backwards-compatible internal changes. Other than backwards-compatible internal changes, the changelogs for both versions talk about `ref-statuses.json` being updated. Updates to `ref-statuses.json` are backwards-compatible changes.

In other words, it looks like all of the changes from this pull request are acceptable for releases.

---

I tested the version of `flake-checker` from this pull request with multiple different `flake.lock` files. It gave errors when I expected it to give errors, and it did not give errors when I expected it to not give errors.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529864`
Commit: `b1f1e442840698946c3c748d299d2ec505a4d810`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flake-checker

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
