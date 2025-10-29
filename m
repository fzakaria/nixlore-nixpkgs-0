From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: use --cross-compile-prefix to skip strerror tests
Date: Wed, 29 Oct 2025 23:16:11 +0000
Message-ID: <451454.c3464897787@nixpkgs.nixlore.dev>
In-Reply-To: <451454@nixpkgs.nixlore.dev>
References: <451454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451454#issuecomment-3464897787
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451454 --additional-package pkgsMusl.openssl.passsthru.tests --additional-package pkgsStatic.openssl.passthru.tests --additional-package pkgsMusl.openssl --additional-package pkgsStatic.openssl`
Commit: `c2e5ce46296c5ffd7d0342d9353f853e337ec7bf`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsMusl.openssl.passsthru.tests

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

  :fast_forward: 1 package marked as broken and skipped:

- pkgsMusl.openssl.passsthru.tests

  :x: 6 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 14 packages built:

- pkgsMusl.openssl
- pkgsMusl.openssl.bin
- pkgsMusl.openssl.debug
- pkgsMusl.openssl.dev
- pkgsMusl.openssl.doc
- pkgsMusl.openssl.man
- pkgsStatic.openssl
- pkgsStatic.openssl.bin
- pkgsStatic.openssl.debug
- pkgsStatic.openssl.dev
- pkgsStatic.openssl.doc
- pkgsStatic.openssl.etc
- pkgsStatic.openssl.man
- pkgsStatic.openssl.passthru.tests.pkg-config
