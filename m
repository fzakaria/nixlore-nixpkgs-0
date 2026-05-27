From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: adher to `select`'s interface
Date: Wed, 27 May 2026 22:37:06 +0000
Message-ID: <525028.c4559207833@nixpkgs.nixlore.dev>
In-Reply-To: <525028@nixpkgs.nixlore.dev>
References: <525028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525028#issuecomment-4559207833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525028`
Commit: `e20cd6adb006694024503cc668763774d6724f83`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.simple-container

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 5 packages built:

- nixos-test-driver
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
