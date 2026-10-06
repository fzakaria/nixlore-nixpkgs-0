From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,nixos/}postfix: remove setgid from sendmail wrapper, remove mailq wrapper
Date: Tue, 06 Oct 2026 00:19:34 +0000
Message-ID: <570671.c6006314875@nixpkgs.nixlore.dev>
In-Reply-To: <570671@nixpkgs.nixlore.dev>
References: <570671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570671#issuecomment-6006314875
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570671 --additional-package mailman.tests --additional-package postfix.tests`
Commit: `56b46d7b1b902f61fd3025adbdd281529382c5ee`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 3 tests built:

- mailman.tests.mailman
- postfix.tests.postfix
- postfix.tests.postfix-raise-smtpd-tls-security-level

  ✅ 3 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- postfix
