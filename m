From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Fri, 15 Aug 2025 14:57:27 +0000
Message-ID: <433400.c3191701368@nixpkgs.nixlore.dev>
In-Reply-To: <433400@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#issuecomment-3191701368
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…And another commit rolled in

```sh-session
$ uname -srvm
Linux 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64
$ git branch --show-current
h2o-4729b66
$ git rev-parse HEAD
930210becbdfde81b6be56ab584f0b6c0c0e5b9e
$ nix-build -A nixosTests.h2o
/nix/store/f2zpnqbpi99naiplx2srcwl0lvki67ky-vm-test-run-h2o-basic
/nix/store/f0da60sqqm4v5cwi821rpma4bgvd12qn-vm-test-run-h2o-mruby
/nix/store/4i2g2ysh9ji2lym07m1rmlvgfvg4g5cr-vm-test-run-h2o-tls-recommendations
```
