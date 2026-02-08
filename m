From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] sssd: 2.11.1 -> 2.12.0
Date: Sun, 08 Feb 2026 21:33:34 +0000
Message-ID: <487727.r3770457148@nixpkgs.nixlore.dev>
In-Reply-To: <487727@nixpkgs.nixlore.dev>
References: <487727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487727#pullrequestreview-3770457148
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine, tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487727 --additional-package nixosTests.sssd-ldap --additional-package nixosTests.sssd-legacy-config`
Commit: `3d63a424521c403c35cb550c92bcaf5754e647a8`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.sssd-ldap
- nixosTests.sssd-legacy-config

  :white_check_mark: 5 packages built:

- autofs5
- freeipa
- python312Packages.sss
- python313Packages.sss
- sssd

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
