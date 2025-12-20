From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/syncthing: Fix race condition when updating from 1.x to 2.x
Date: Sat, 20 Dec 2025 18:42:25 +0000
Message-ID: <472707.r3601223412@nixpkgs.nixlore.dev>
In-Reply-To: <472707@nixpkgs.nixlore.dev>
References: <472707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472707#pullrequestreview-3601223412
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/59007cae210d251439c72ff6906bcbf9f8b522a9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I believe that this change is acceptable for release because this change is a bug fix.

I tested this pull request by building all of Nixpkgs’s Syncthing-related NixOS tests. They all built successfully. I also tested this pull request using [this custom NixOS test that I wrote](https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3652463548). That custom NixOS test also built successfully.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472707`
Commit: `1460b407c455b19ee24151350574630e14ec5582`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
