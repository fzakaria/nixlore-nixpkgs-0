From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: convert to RFC42-style settings
Date: Fri, 27 Feb 2026 05:04:54 +0000
Message-ID: <494576.c3970816179@nixpkgs.nixlore.dev>
In-Reply-To: <494576@nixpkgs.nixlore.dev>
References: <494576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494576#issuecomment-3970816179
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494576`
Commit: [`4b0b29d7a5ece1f934f83acf8c4a4d33ae935c03`](https://github.com/NixOS/nixpkgs/commit/4b0b29d7a5ece1f934f83acf8c4a4d33ae935c03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b0b29d7a5ece1f934f83acf8c4a4d33ae935c03..pull/494576/head))
Merge: [`b25bfd806c2e7b9f7121a003eaba6ec79c768adf`](https://github.com/NixOS/nixpkgs/commit/b25bfd806c2e7b9f7121a003eaba6ec79c768adf)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22473075040

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
