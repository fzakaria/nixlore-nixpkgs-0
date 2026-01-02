From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.i686-embedded.OVMF
Date: Fri, 02 Jan 2026 18:38:47 +0000
Message-ID: <474967.c3706004971@nixpkgs.nixlore.dev>
In-Reply-To: <474967@nixpkgs.nixlore.dev>
References: <474967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474967#issuecomment-3706004971
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can suppress these errors by adding the following to your overlay:
> 
> OVMF = prev.OVMF.overrideAttrs { env.NIX_CFLAGS_COMPILE = "-Wno-error=format"; };

It works, thanks a lot!
