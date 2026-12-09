From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 07:19:00 +0000
Message-ID: <599710.c7543529587@nixpkgs.nixlore.dev>
In-Reply-To: <599710@nixpkgs.nixlore.dev>
References: <599710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599710#issuecomment-7543529587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599710`
Commit: `e85d0cda61bd1bbf58518a39ae19259fa2bf974d`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- nixosTests.simple-container
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 1 package built:

- nixos-test-driver
