From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport staging-25.11] lowdown: 2.0.2 -> 2.0.4
Date: Thu, 05 Feb 2026 01:51:22 +0000
Message-ID: <466660.r3754132346@nixpkgs.nixlore.dev>
In-Reply-To: <466660@nixpkgs.nixlore.dev>
References: <466660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466660#pullrequestreview-3754132346
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/c1e7524d5714cecd849d4af3fcd4834db74049cc/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

As far as I can tell, all of the changes from this pull request are backwards compatible. I looked at the patch notes for [lowdown version 2.0.3](https://github.com/kristapsdz/lowdown/releases/tag/VERSION_2_0_3) and [lowdown version 2.0.4](https://github.com/kristapsdz/lowdown/releases/tag/VERSION_2_0_4). They don’t mention any breaking changes. In other words, I think that this pull request is acceptable for backporting.

I built and tested this pull request on a `x86_64-linux` NixOS system. Everything seemed to work fine.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
