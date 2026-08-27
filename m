From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] syncthing-relay: 2.1.2 -> 2.1.3
Date: Thu, 27 Aug 2026 09:31:15 +0000
Message-ID: <556958.r5039281301@nixpkgs.nixlore.dev>
In-Reply-To: <556958@nixpkgs.nixlore.dev>
References: <556958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556958#pullrequestreview-5039281301
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/0130e924157450b98f3a97644a36cdca0259d2b8/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I looked at [the release notes for Syncthing version 2.1.3](https://github.com/syncthing/syncthing/releases/tag/v2.1.3). It looks like the only changes in this release are fixes and behind-the-scenes changes. It doesn’t look like there are any breaking changes which means that the changes in this pull request are acceptable for release.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556958 --additional-package syncthing-discovery.tests --additional-package syncthingtray-minimal.tests --additional-package syncthingtray.tests --additional-package syncthing.tests --additional-package syncthing-relay.tests`
Commit: `c55417e296b540e2c5a88117527dcb60d4c6e4d8`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- syncthingtray-minimal.tests
- syncthingtray.tests

  :white_check_mark: 11 packages built:

- syncthing
- syncthing-discovery
- syncthing.tests.syncthing (syncthing-relay.tests.syncthing)
- syncthing.tests.syncthing-guiPassword (syncthing-relay.tests.syncthing-guiPassword)
- syncthing.tests.syncthing-guiPasswordFile (syncthing-relay.tests.syncthing-guiPasswordFile)
- syncthing.tests.syncthing-init (syncthing-relay.tests.syncthing-init)
- syncthing.tests.syncthing-no-settings (syncthing-relay.tests.syncthing-no-settings)
- syncthing.tests.syncthing-relay (syncthing-relay.tests.syncthing-relay)
- syncthing-relay
- syncthingtray
- syncthingtray-minimal

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
