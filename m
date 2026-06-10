From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add flint lang packages
Date: Wed, 10 Jun 2026 19:35:40 +0000
Message-ID: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR adds two new packages:

- `flintc`: The Flint programming language compiler and language server (`flintc` + `fls`)
- `fip-c`: The C Interop Module utilizing the Flint Interop Protocol

Both packages are built from source.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md]

## Additional context

- Maintainer addition (`zweiler1`) is included in the same PR as the first commit.

---

**Note for reviewers:** This is my first contribution to nixpkgs, so I hope I got everything correct, but am not 100% sure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530494
base-commit: 2a165e101bbd61073867efe797480d830b943f1c
