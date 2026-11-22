From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.13 -> 3.8.14
Date: Sun, 22 Nov 2026 08:32:51 +0000
Message-ID: <590493.c7076584806@nixpkgs.nixlore.dev>
In-Reply-To: <590493@nixpkgs.nixlore.dev>
References: <590493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590493#issuecomment-7076584806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590493 --package gnutls --package gnutls.tests`
Commit: `1daa6b6db203311f8ae923da8cb7a39884e2035d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- gnutls.tests.ffmpeg
- gnutls.tests.openconnect
- gnutls.tests.qemu
- gnutls.tests.rsyslog

  :white_check_mark: 8 packages built:

- gnutls
- gnutls.tests.curlWithGnuTls
- gnutls.tests.emacs
- gnutls.tests.knot-resolver_5
- gnutls.tests.ngtcp2-gnutls
- gnutls.tests.python3-gnutls
- gnutls.tests.samba
- gnutls.tests.static
