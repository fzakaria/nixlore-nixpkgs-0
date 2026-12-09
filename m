From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mm-tools: fix thpmaps runtime dependencies
Date: Wed, 09 Dec 2026 07:35:28 +0000
Message-ID: <596025.c7543899031@nixpkgs.nixlore.dev>
In-Reply-To: <596025@nixpkgs.nixlore.dev>
References: <596025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596025#issuecomment-7543899031
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> linuxKernel.packages.linux_6_1.mm-tools.outPath
"/nix/store/gc30p7liqy82nhahahsbzrpnnmn0p5cl-mm-tools-6.18.66"

nix-repl> linuxKernel.packages.linux_7_3.mm-tools.outPath
"/nix/store/gc30p7liqy82nhahahsbzrpnnmn0p5cl-mm-tools-6.18.66"

nix-repl> linuxPackages_xanmod.mm-tools.outPath
"/nix/store/gc30p7liqy82nhahahsbzrpnnmn0p5cl-mm-tools-6.18.66"
```

huh i though the linuxPackages set would vary between kernel versions o.O
