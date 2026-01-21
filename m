From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Wed, 21 Jan 2026 10:50:34 +0000
Message-ID: <462247.c3777433957@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3777433957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently you don't want to apply it to 9.12.3?
```
applying patch /nix/store/frl3xlnjgsiisd57qzhsl64ch3l7p8yk-ghc-rts-Fix-compile-on-powerpc64-elf-v1.patch
patching file rts/StgCRunAsm.S
Reversed (or previously applied) patch detected!  Assume -R? [n] 
```

It seems that it's the only version with this problem, at least among those built on Hydra:
https://hydra.nixos.org/eval/1822157?filter=haskell.compiler&compare=1822139#tabs-now-fail
