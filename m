From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Fri, 26 Jun 2026 23:18:57 +0000
Message-ID: <535733.c4814048709@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814048709
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, thanks!

> ```nix
> blesh.overrideAttrs {
>   version = "nightly-20260310+b99cadb";
>   [...]
> }
> ```
> 
> It did not work. So the issue seems to be with the new build from source system.

> BTW, I just updated my configuration to use the latest nightly version of blesh, and it still works. It is definitely not a problem with blesh. See:
> 
> https://codeberg.org/giggio/home-manager-config/commit/9ee4d9d2ebb1a822eb1775d4b061d7ae1087b332#diff-c05bd2de6f96aeae6d670bdf6fb800d1ffa2d68d

I'm not familiar with NixOS, but the above seems to imply that `nightly-20260310+b99cadb` doesn't work, but `nightly-20260621+6cffa91` works. However, these do not seem to be directly compared because the ways to set up `ble.sh` seem different. For example, what happens when you use `b99cadb` with [the new setting in your home-manager-config](https://codeberg.org/giggio/home-manager-config/commit/9ee4d9d2ebb1a822eb1775d4b061d7ae1087b332#diff-c05bd2de6f96aeae6d670bdf6fb800d1ffa2d68d). Or, what happens when you use `6cffa91` with [the older setting of `blesh.overrideAttrs` shown in the original report](https://github.com/NixOS/nixpkgs/issues/535733#issue-4753645760)?
