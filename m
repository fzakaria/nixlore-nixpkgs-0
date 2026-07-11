From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/nfsd: allow exports to be an attrset
Date: Sat, 11 Jul 2026 23:06:49 +0000
Message-ID: <540878.c4949089178@nixpkgs.nixlore.dev>
In-Reply-To: <540878@nixpkgs.nixlore.dev>
References: <540878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540878#issuecomment-4949089178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540878 --additional-package nixosTests.nfs4`
Commit: `eddcf3acbe30624168efa62c03f487a6ee59156f`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.nfs4.kerberos
- nixosTests.nfs4.simple
