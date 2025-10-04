From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Sat, 04 Oct 2025 23:37:52 +0000
Message-ID: <448477.c3368605275@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3368605275
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448477`
Commit: [`5bb5dab0e77ba97cbb87bcb4953fc86190b0896f`](https://github.com/NixOS/nixpkgs/commit/5bb5dab0e77ba97cbb87bcb4953fc86190b0896f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bb5dab0e77ba97cbb87bcb4953fc86190b0896f..pull/448477/head))
Merge: [`fc731eeb15a098b71f5e42c4888847f515e47dcc`](https://github.com/NixOS/nixpkgs/commit/fc731eeb15a098b71f5e42c4888847f515e47dcc)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18250724635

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

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.simple
