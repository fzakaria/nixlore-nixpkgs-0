From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Fri, 15 Aug 2025 11:35:03 +0000
Message-ID: <433400.c3191312329@nixpkgs.nixlore.dev>
In-Reply-To: <433400@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#issuecomment-3191312329
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another commit came thru…

```console
$ uname -srvm
Linux 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64
$ git branch --show-current
h2o-4729b66
$ git rev-parse HEAD
0d5512de12ebf3bebb38675b62d2b765dd0cfece
$ nix-build -A nixosTests.h2o
/nix/store/clzgpygal53srrs0b6s4zdxk2cmmmk4b-vm-test-run-h2o-basic
/nix/store/ka0y2b2v3jrn13s33qw66pxppvdg840f-vm-test-run-h2o-mruby
/nix/store/skk0l2wcfk2v4vcwqr3ql463y19mmxf8-vm-test-run-h2o-tls-recommendations
```
