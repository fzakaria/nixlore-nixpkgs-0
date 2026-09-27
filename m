From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {php,wordpress}: fix cross compile
Date: Sun, 27 Sep 2026 12:27:03 +0000
Message-ID: <567068.c5855809315@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068#issuecomment-5855809315
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was your test-setup specifically?

On bf44fabfef06c3ec9a793caa414a8c283ef558c2, `nix-build -A pkgsCross.aarch64-multiplatform.php` fails with

```
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash: line 1: /build/php-8.4.25/sapi/cli/php: cannot execute binary file: Exec format error
make[1]: *** [Makefile:432: install-pear-installer] Error 126
make: *** [Makefile:437: install-pear] Error 2
make: *** Waiting for unfinished jobs....
```

(drv is `/nix/store/mdbdgx8c1mg3bf7aigimvfh5p5bdj601-php-aarch64-unknown-linux-gnu-8.4.25.drv`)
