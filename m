From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: djgpp_i686
Date: Wed, 11 Feb 2026 14:43:45 +0000
Message-ID: <489130.c3884889723@nixpkgs.nixlore.dev>
In-Reply-To: <489130@nixpkgs.nixlore.dev>
References: <489130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489130#issuecomment-3884889723
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix it, but it's nontrivial to apply the patch.

https://gitlab.archlinux.org/archlinux/packaging/packages/gmp/-/blob/d7780ba0a7f8f0694b24c8fff429bed97b97deec/gmp-gcc-15.patch
