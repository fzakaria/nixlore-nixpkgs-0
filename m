From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/system-path: don't link `/etc/xdg/` uncoditionally"
Date: Wed, 24 Jun 2026 00:45:09 +0000
Message-ID: <534752.c4784843936@nixpkgs.nixlore.dev>
In-Reply-To: <534752@nixpkgs.nixlore.dev>
References: <534752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534752#issuecomment-4784843936
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534752`
Commit: `b12656477c958885ea7469f18efe45967fee22c1`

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

- nixpkgs-manual
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
