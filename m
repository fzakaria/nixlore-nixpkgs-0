From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] fishPlugins.done: 1.20.0 -> 1.20.1
Date: Thu, 05 Feb 2026 15:24:53 +0000
Message-ID: <468454.r3757804239@nixpkgs.nixlore.dev>
In-Reply-To: <468454@nixpkgs.nixlore.dev>
References: <468454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468454#pullrequestreview-3757804239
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

I looked through [the patch notes for version 1.20.1 of done](https://github.com/franciscolourenco/done/releases/tag/1.20.1). It looks like version 1.20.1 of done added some bug fixes and one new feature. It does not look like it added any breaking changes so I think that the changes in this pull request are acceptable for release.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468454`
Commit: `48b1478be11e1597e53c85482e38c4b15101acc9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.done

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
