From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picolibc: use stdenvNoLibc for no circular dep + buildPackages.stdenv.cc
Date: Wed, 29 Jul 2026 05:15:16 +0000
Message-ID: <546709.c5113531193@nixpkgs.nixlore.dev>
In-Reply-To: <546709@nixpkgs.nixlore.dev>
References: <546709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546709#issuecomment-5113531193
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -E '(import ./. {}).pkgsCross.aarch64-multiplatform.picolibc' --builders ""
/nix/store/gbgv39nm0fkbl5464ngmdg1x97mahp5a-picolibc-aarch64-unknown-linux-gnu-1.8.9-2
```
