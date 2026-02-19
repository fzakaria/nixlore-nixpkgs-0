From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.51.0 -> 1.52.0
Date: Thu, 19 Feb 2026 00:05:16 +0000
Message-ID: <489326.r3822808355@nixpkgs.nixlore.dev>
In-Reply-To: <489326@nixpkgs.nixlore.dev>
References: <489326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489326#pullrequestreview-3822808355
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On aarch64-darwin, after rebasing on top of staging-next:

```console
$  nix-build -A pkgs.libuv.passthru.tests
/nix/store/w84nyk0pbiq368lvw5y127700rhfcm7j-bind-9.20.18
/nix/store/a2lzjpilc5nvzg8avca08h1mxqvgy3sx-sbcl-cl-libuv-20230618-git
/nix/store/75il5jm3qk6vxiqar1k8dif88z54rqr8-cmake-4.1.2
/nix/store/sqf07m9130xgw995bhr4km1mg4qx7xpq-knot-resolver_5-5.7.6
/nix/store/v5k9qbf84w07qzyqnl6jcay9f6xrixnn-libluv-1.51.0-2
/nix/store/7j25pzkrj70sz89ijm6jczgvccxaq7z7-luajit2.1-luv-1.51.0-2
/nix/store/gdkksa2c898gxdjw4wwhmi3v9y5aip7x-mosquitto-2.0.22
/nix/store/6p2hlij9h0k3523d4m5gzxcikbh479aj-neovim-0.11.6
/nix/store/sk20bwabz7141j1szl8k2nfspjbadm8k-nodejs-24.13.0
/nix/store/dbcbnyys7baq99z11adf4zygdrxqrl0q-ocaml5.4.0-luv-0.5.12
/nix/store/yasn965150qiwyidxhzc1l96il4ikfjj-check-meta-pkg-config-modules-for-libuv-1.52.0
/nix/store/39qlp9ldiapazms61rsicxcx4l8dkl4p-python3.13-pyuv-1.4.0
/nix/store/7w38z87a1ik06zyf0ccqv2g895njbypm-python3.13-uvloop-0.22.1
/nix/store/mmrkpwpb1d3w19z05swqrcdh6r3zxn3i-libuv-static-arm64-apple-darwin-1.52.0
```

Reviewed-by: aduh95 <aduh95@users.noreply.github.com>
