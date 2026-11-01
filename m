From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sshd: add mldsa44-ed25519 host key
Date: Sun, 01 Nov 2026 06:07:51 +0000
Message-ID: <581658.c6554254082@nixpkgs.nixlore.dev>
In-Reply-To: <581658@nixpkgs.nixlore.dev>
References: <581658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581658#issuecomment-6554254082
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581658 -p openssh -p openssh.passthru.tests`
Commit: [`f4165f519a7b1cdd9f0ac452c837ebc069122e24`](https://github.com/NixOS/nixpkgs/commit/f4165f519a7b1cdd9f0ac452c837ebc069122e24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4165f519a7b1cdd9f0ac452c837ebc069122e24..pull/581658/head))
Merge: [`a117626942fe758dc941a6a0fb14e4e290466f46`](https://github.com/NixOS/nixpkgs/commit/a117626942fe758dc941a6a0fb14e4e290466f46)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/41279010039/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- openssh.passthru.tests.nixosTest
:white_check_mark: 3 tests built:

- openssh.passthru.tests.initrd-network-openssh
- openssh.passthru.tests.borgbackup-integration
- openssh.passthru.tests.openssh
:white_check_mark: 1 package built:

- openssh

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- openssh.passthru.tests.openssh
:white_check_mark: 1 package built:

- openssh
:grey_question: 3 packages not supported on this runner:

- openssh.passthru.tests.initrd-network-openssh
- openssh.passthru.tests.borgbackup-integration
- openssh.passthru.tests.nixosTest

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- openssh.passthru.tests.openssh
:white_check_mark: 1 package built:

- openssh
:grey_question: 2 packages not supported on this runner:

- openssh.passthru.tests.borgbackup-integration
- openssh.passthru.tests.initrd-network-openssh
