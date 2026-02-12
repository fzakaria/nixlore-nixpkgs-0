From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Thu, 12 Feb 2026 20:17:40 +0000
Message-ID: <480468.c3893177306@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3893177306
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I *think* this is working again and the problem was an upstream bug that’s fixed in MediaWiki 1.45.1 (cf. ec57e782751e30b7b97907a4b14a7b584e14f3ec).

I now have a consistently reproducible build and test success and have asked a friend to run `nixpkgs-review` to confirm as well, which also resulted in success.

I have rebased and fixed merge conflicts, including all updates to the service and its tests which have been made since the original version of this PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480468 --additional-package nixosTests.mediawiki.sqlite`
Commit: `dd92a3181ad9ff5de8950fbd2c936301f123095a`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.mediawiki.sqlite

  :white_check_mark: 1 package built:

- nixpkgs-manual
