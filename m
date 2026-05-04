From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/user: migrate to RFC 42-style settings
Date: Mon, 04 May 2026 06:12:14 +0000
Message-ID: <516329.c4368682802@nixpkgs.nixlore.dev>
In-Reply-To: <516329@nixpkgs.nixlore.dev>
References: <516329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516329#issuecomment-4368682802
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516329 --additional-package nixosTests.systemd-user-settings`
Commit: [`32c484b75e525aef7d76167f811eda3e45d54b94`](https://github.com/NixOS/nixpkgs/commit/32c484b75e525aef7d76167f811eda3e45d54b94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32c484b75e525aef7d76167f811eda3e45d54b94..pull/516329/head))
Merge: [`3035852fd23a94b6ca8addcd59110aec9d438e22`](https://github.com/NixOS/nixpkgs/commit/3035852fd23a94b6ca8addcd59110aec9d438e22)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25302063239

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.simple
- nixosTests.systemd-user-settings

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
