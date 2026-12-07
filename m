From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perlPackages.JSONPP: fix cross compilation
Date: Mon, 07 Dec 2026 20:58:07 +0000
Message-ID: <598439.c7495914821@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439#issuecomment-7495914821
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Thank you for the quick reply!

You can use `nix build .#pkgsCross.aarch64-multiplatform.perlPackages.JSONPP` to reproduce

Without this pr, it fails with
```
Checking if your kit is complete...
Looks good
JSON::PP 2.27300 is not available
 at /nix/store/4chah0a2s8lykk08rgf2kazgnvypibfn-perl-aarch64-unknown-linux-gnu-5.42.3/lib/perl5/5.42.3/CPAN/Meta.pm line 616.
 ```
