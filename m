From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0-untagged-2025-08-14_=E2=86=92_2.3.0-?= =?utf-8?q?rolling-2025-08-22?=
Date: Fri, 22 Aug 2025 08:00:10 +0000
Message-ID: <435772.c3213456748@nixpkgs.nixlore.dev>
In-Reply-To: <435772@nixpkgs.nixlore.dev>
References: <435772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435772#issuecomment-3213456748
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh-session
$ uname -srvm
Linux 6.12.42 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug 15 10:14:14 UTC 2025 x86_64
$ git branch --show-current
h2o-c61611c
$ git rev-parse HEAD
37cb69ecdcceacd8588f5085622521c90e5c9386
$ nix-build -A nixosTests.h2o
/nix/store/0jm36hnza4jld7d8nrh0sjy0pz280sv5-vm-test-run-h2o-basic
/nix/store/8dmmq5q42ff0xzyr4irg5x40jz4pks5y-vm-test-run-h2o-mruby
/nix/store/al5w6qll2lp2rjimrd1acdjj6a0cf2ry-vm-test-run-h2o-tls-recommendations
```
