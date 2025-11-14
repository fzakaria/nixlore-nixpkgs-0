From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Fri, 14 Nov 2025 03:35:55 +0000
Message-ID: <460877.c3530682909@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3530682909
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nim BDFL says the "LTS" release is 2.2.X
> 
> So following discussion in Nim community channels I think the path forward would be to either remove nim1 (and either update or remove the 1-2 packages that actively depend on it) Or just kick the can down the road an remove it later but keep it as `nim1`. But I imagine the refactoring you plan to do will be much simpler if you aren't handling different versions.
> 
> If folks _really_ want a nim 1.6 packaged for nix it's straightforward enough to obtain from an old `nixpkgs` release or to repackage from the existing derivation.

I am going to do a big refractor of one removing the 1_2 packages and combining them in `nim` and `nim-unwrapped` and completely remove nim1 (throw eol) nim-1_0 (throw eol), nim-unwrapped-1_0 (throw eol), nim_unwrapped-1_0 (throw eol) and just have the other v2 packages and other packages alias to those two.
