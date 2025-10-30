From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: use --cross-compile-prefix to skip strerror tests
Date: Thu, 30 Oct 2025 00:14:40 +0000
Message-ID: <451454.c3465438894@nixpkgs.nixlore.dev>
In-Reply-To: <451454@nixpkgs.nixlore.dev>
References: <451454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451454#issuecomment-3465438894
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451454 --additional-package pkgsMusl.openssl --additional-package pkgsStatic.openssl --additional-package pkgsMusl.openssl.passthru.tests --additional-package pkgsStatic.openssl.passthru.tests`
Commit: `27278f6e01f295df6e9af60f994e1e200e6ce8a0`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 16 packages built:

- pkgsMusl.openssl
- pkgsMusl.openssl.bin
- pkgsMusl.openssl.debug
- pkgsMusl.openssl.dev
- pkgsMusl.openssl.doc
- pkgsMusl.openssl.man
- pkgsMusl.openssl.passthru.tests.pkg-config
- pkgsStatic.openssl
- pkgsStatic.openssl.bin
- pkgsStatic.openssl.debug
- pkgsStatic.openssl.dev
- pkgsStatic.openssl.doc
- pkgsStatic.openssl.etc
- pkgsStatic.openssl.man
- pkgsStatic.openssl.passthru.tests.pkg-config
- tests.cross.mbuffer

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 15 packages built:

- pkgsMusl.openssl
- pkgsMusl.openssl.bin
- pkgsMusl.openssl.debug
- pkgsMusl.openssl.dev
- pkgsMusl.openssl.doc
- pkgsMusl.openssl.man
- pkgsMusl.openssl.passthru.tests.pkg-config
- pkgsStatic.openssl
- pkgsStatic.openssl.bin
- pkgsStatic.openssl.debug
- pkgsStatic.openssl.dev
- pkgsStatic.openssl.doc
- pkgsStatic.openssl.etc
- pkgsStatic.openssl.man
- pkgsStatic.openssl.passthru.tests.pkg-config
