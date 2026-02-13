From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Fri, 13 Feb 2026 12:45:27 +0000
Message-ID: <480468.r3797088763@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#pullrequestreview-3797088763
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM now I think, the test also runs fine for me.

For other reviewers: The diff looks way bigger than it actually is since some things had to be refactored slightly, so I'd recommend looking at the changes side by side rather than trying to make sense of github's view.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480468 --additional-package nixosTests.mediawiki.sqlite`
Commit: `dd92a3181ad9ff5de8950fbd2c936301f123095a`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.mediawiki.sqlite

Reviewed-by: maevii <maevii@users.noreply.github.com>
