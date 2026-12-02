From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_2.3.0-rolling-2026-11-14_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-12-02?=
Date: Wed, 02 Dec 2026 08:06:27 +0000
Message-ID: <596475.c7339011213@nixpkgs.nixlore.dev>
In-Reply-To: <596475@nixpkgs.nixlore.dev>
References: <596475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596475#issuecomment-7339011213
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ uname -srmv
Linux 7.2.15 #1-NixOS SMP PREEMPT_DYNAMIC @1793537085 x86_64
$ nix-build -A h2o -A h2o.tests --no-out-link
/nix/store/gbfymi0vpp41zg5w479wnjgj7p5lvb6w-h2o-2.3.0-rolling-2026-12-02
/nix/store/gnnfihh789lg8011z73wj7n9hgn8y47s-vm-test-run-h2o-basic
/nix/store/jbxp8kp0p3wl6k7zlryaqrsvksk9ciqr-vm-test-run-h2o-mruby
/nix/store/gfnfsas29bzbmr9w7ccmw8v1dma9pwhf-vm-test-run-h2o-tls-recommendations
```
