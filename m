From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty on aarch64-darwin
Date: Thu, 06 Nov 2025 10:53:16 +0000
Message-ID: <448279.c3496546324@nixpkgs.nixlore.dev>
In-Reply-To: <448279@nixpkgs.nixlore.dev>
References: <448279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448279#issuecomment-3496546324
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this when trying to build your MR
```
error: builder for '/nix/store/l003gsky9gdnmxsqh4wvrsyn8lkbkffy-kitty-0.44.0.drv' failed with exit code 2;
       last 10 log lines:
       > Screen contents:
       > /nix/store/2g3h900iy7ri455lyjycpmjx6fw8pgi4-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment
       >
       > ----------------------------------------------------------------------
       > Ran 148 tests in 136.167s
       >
       > FAILED (errors=1, skipped=4)
       > All Go tests succeeded, ran in 137.1 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix log /nix/store/l003gsky9gdnmxsqh4wvrsyn8lkbkffy-kitty-0.44.0.drv'.
```
