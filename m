From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn (darwin): 6.4.0 -> 6.5.0
Date: Sun, 07 Jun 2026 19:20:57 +0000
Message-ID: <528944.c4643749402@nixpkgs.nixlore.dev>
In-Reply-To: <528944@nixpkgs.nixlore.dev>
References: <528944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528944#issuecomment-4643749402
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IogaMaster Thanks for the review. I fixed the commit message and added `__structuredAttrs = true;` in [635db11](https://github.com/NixOS/nixpkgs/commit/635db119eb715a889fff0de9e91849de85ac33cd).
> 
> Looking at __structuredAttrs' documentation, I see it has something to do with how attrs are passed to the builder, and that it should be enabled for all new packages.
> 
> Does adding it here do anything to affect the build, or is it just to bring it up to the same standards as new packages?
> 
> Just trying to understand as this is one of my first contributions. Thanks :)

It apparently is a cleaner way for nix to work the plumbing of a package in this repo.
See this for more details:
https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs
