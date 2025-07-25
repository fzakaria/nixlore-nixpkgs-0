From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_movim:_0.30.1_=E2=86=92_0.31?=
Date: Fri, 25 Jul 2025 01:15:53 +0000
Message-ID: <428198.c3115548869@nixpkgs.nixlore.dev>
In-Reply-To: <428198@nixpkgs.nixlore.dev>
References: <428198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428198#issuecomment-3115548869
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
movim-0.31
$ git rev-parse HEAD
a5277318f30380a7fe6e33ee02fb70bcf3006b59
$ uname -srvm
Linux 6.12.39 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 17 16:37:24 UTC 2025 x86_64
$ nix-build -A movim
/nix/store/yg43a3l8rsvwwdbh822z22y87w1ly3ni-movim-0.31
$ nix-build -A nixosTests.movim
/nix/store/67imkv00p3m7qgvbrxnl0dphyhr9qz16-vm-test-run-movim-ejabberd-h2o
/nix/store/l1zc8n4lkcf0zp4szvrb6z61mn0w3skg-vm-test-run-movim-prosody-nginx
