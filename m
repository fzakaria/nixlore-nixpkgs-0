From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Thu, 25 Sep 2025 03:51:44 +0000
Message-ID: <445935.c3332000900@nixpkgs.nixlore.dev>
In-Reply-To: <445935@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#issuecomment-3332000900
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, when I run this on x86_64-darwin, I get the following error:

```
error: hash mismatch in fixed-output derivation '/nix/store/vw8am0kvf2iqnfhfsgjw4srrhlshk4y3-gdscript-formatter-0.8.1-vendor-staging.drv':
         specified: sha256-0W3R5xM9cc/f28w9vGeIJNDd0MnKQXO5S1AKyFUHKKc=
            got:    sha256-coZ2dzFg2Ej+wpLRmMU1DyIKp5usdqXawFnmZ47Aoss=
error: 1 dependencies of derivation '/nix/store/lnrihwy8v15yb695x51ci06bbqrxzyga-gdscript-formatter-0.8.1-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4m4a2mnc8w354g4y211569bs7c4i9kd-gdscript-formatter-0.8.1.drv' failed to build
```

It seems like one of the dependencies might be different on macOS, causing the hash to be different? I'll look into it, but if anyone has run into this issue before/know how to fix it, any assistance would be appreciated!
