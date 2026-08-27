From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] wootility: 5.3.1 -> 5.3.2
Date: Thu, 27 Aug 2026 08:22:54 +0000
Message-ID: <556951.r5038698886@nixpkgs.nixlore.dev>
In-Reply-To: <556951@nixpkgs.nixlore.dev>
References: <556951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556951#pullrequestreview-5038698886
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

I looked at [the changelog for Wootility v5.3.2](https://wooting.io/wootility/changelogs/5.3.2). It looks like the only changes are a few bug fixes and one new feature (“[ARM] Added support for Lekker Tikken Light switches.”). It doesn’t look like there are any breaking changes which means that the changes in this pull request are acceptable for releases.

---

I tested out this pull request on NixOS 26.05, and everything seemed to work fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556951`
Commit: `96d04045c4df49b01d20769a07c60960c6c15b34`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wootility

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
