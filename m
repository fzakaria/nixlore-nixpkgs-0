From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberasurecode: fix loading backends on darwin
Date: Thu, 12 Nov 2026 09:49:18 +0000
Message-ID: <587085.c6820304078@nixpkgs.nixlore.dev>
In-Reply-To: <587085@nixpkgs.nixlore.dev>
References: <587085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587085#issuecomment-6820304078
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587085 --tests`
Commit: [`48c8542c8ba7c9c445b7ff72366b856a7e0e249b`](https://github.com/NixOS/nixpkgs/commit/48c8542c8ba7c9c445b7ff72366b856a7e0e249b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48c8542c8ba7c9c445b7ff72366b856a7e0e249b..pull/587085/head))
Merge: [`14bbd054a27121b2c0a04644ee343069df980b2a`](https://github.com/NixOS/nixpkgs/commit/14bbd054a27121b2c0a04644ee343069df980b2a)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/43193178698/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 test built:

- liberasurecode.tests.pkg-config
:white_check_mark: 5 packages built:

- liberasurecode
- python313Packages.pyeclib
- python314Packages.pyeclib
- python314Packages.swift
- python313Packages.swift

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- liberasurecode.tests.pkg-config
:white_check_mark: 5 packages built:

- liberasurecode
- python314Packages.pyeclib
- python313Packages.pyeclib
- python314Packages.swift
- python313Packages.swift

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- liberasurecode.tests.pkg-config
:white_check_mark: 5 packages built:

- liberasurecode
- python313Packages.pyeclib
- python313Packages.swift
- python314Packages.pyeclib
- python314Packages.swift
