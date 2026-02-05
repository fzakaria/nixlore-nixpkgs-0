From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tamarin-prover: add patch to allow maude 3.5.1
Date: Thu, 05 Feb 2026 19:46:31 +0000
Message-ID: <468808.r3759077912@nixpkgs.nixlore.dev>
In-Reply-To: <468808@nixpkgs.nixlore.dev>
References: <468808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468808#pullrequestreview-3759077912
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

This pull request only contains a bug fix which means that it is acceptable for releases.

I tested out 79863d09e9e28ed4b40d06eeed0c9265f78d34a0 (the tip of the `release-25.11` branch at the time) on NixOS. I tried building `tamarin-prover` using that revision of Nixpkgs, and (as expected) it failed to build even if I explicitly allowed the building of broken packages. I then tested out this pull request. I can confirm that this pull request fixes the build failure.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468808`
Commit: `1dec0296d78920b574e818d582f0e08c68040fb0`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tamarin-prover

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
