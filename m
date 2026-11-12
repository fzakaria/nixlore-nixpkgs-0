From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: 2.5.2 -> 2.5.3
Date: Thu, 12 Nov 2026 16:14:55 +0000
Message-ID: <585995.c6829066434@nixpkgs.nixlore.dev>
In-Reply-To: <585995@nixpkgs.nixlore.dev>
References: <585995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585995#issuecomment-6829066434
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585995 --tests --checkout commit --package pcsclite --package pcsc-tools --package ccid`
Commit: [`f308e09973dea1722237e8f56eb2c45d1214e237`](https://github.com/NixOS/nixpkgs/commit/f308e09973dea1722237e8f56eb2c45d1214e237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f308e09973dea1722237e8f56eb2c45d1214e237..pull/585995/head))
Merge: [`06ead113b3286836f8ded96a894d0e0ed2997667`](https://github.com/NixOS/nixpkgs/commit/06ead113b3286836f8ded96a894d0e0ed2997667)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43247649694/attempts/3

---
### `x86_64-linux`
:white_check_mark: 5 tests built:

- pcsc-tools.tests.version
- pcsclite.tests.pkg-config
- pcsclite.tests.version
- pcsclite.tests.pcsc-spy
- pcsclite.tests.nixos
:white_check_mark: 3 packages built:

- ccid
- pcsclite
- pcsc-tools

---
### `aarch64-linux`
:white_check_mark: 4 tests built:

- pcsc-tools.tests.version
- pcsclite.tests.pkg-config
- pcsclite.tests.version
- pcsclite.tests.pcsc-spy
:white_check_mark: 3 packages built:

- ccid
- pcsclite
- pcsc-tools
:grey_question: 1 package not supported on this runner:

- pcsclite.tests.nixos

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 tests built:

- pcsc-tools.tests.version
- pcsclite.tests.pcsc-spy
- pcsclite.tests.pkg-config
- pcsclite.tests.version
:white_check_mark: 3 packages built:

- ccid
- pcsc-tools
- pcsclite
:grey_question: 1 package not supported on this runner:

- pcsclite.tests.nixos
