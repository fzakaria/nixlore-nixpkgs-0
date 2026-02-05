From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] nps: 0.2.9 -> 0.2.12; add mdaniels5757 as co-maintainer; set updateScript
Date: Thu, 05 Feb 2026 16:41:47 +0000
Message-ID: <469328.r3758232205@nixpkgs.nixlore.dev>
In-Reply-To: <469328@nixpkgs.nixlore.dev>
References: <469328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469328#pullrequestreview-3758232205
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/27405ba05e6a42f5040bd1b884d92b36240ad2a9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I ran `git -C <path to nps repository> log --reverse v0.2.9..v0.2.11`, and read through the commit log. I also read through [the patch notes for version 0.2.12 of `nps`](https://github.com/OleMussmann/nps/releases/tag/v0.2.12). Based on what I read, it looks like the new version of `nps` adds some new features and bug fixes and does not make any breaking changes. In addition to updating `nps`, this pull request also adds a new maintainer and an update script to Nixpkgs’s `nps` package. Adding a new maintainer and an update script to a package is essentially adding new features to that package. Those two changes definitely are not breaking changes.

Based on those facts, I think that the changes in this pull request are acceptable for releases.

I tested out this pull request on an `x86_64-linux` NixOS system. Everything seemed to work fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469328`
Commit: `5770084e5c9e082d11287a0adec4c82a55c583ba`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nps

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
