From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rns,lxmf: simplfify
Date: Wed, 24 Jun 2026 21:08:08 +0000
Message-ID: <535074.rc3470323408@nixpkgs.nixlore.dev>
In-Reply-To: <535074.patch.4f83cf346539@nixpkgs.nixlore.dev>
References: <535074@nixpkgs.nixlore.dev> <535074.patch.4f83cf346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535074#discussion_r3470323408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxmf/package.nix b/pkgs/by-name/lx/lxmf/package.nix
> @@ -2,13 +2,4 @@
>    python3Packages,
>  }:
>  
> -let
> -  pythonPackages = python3Packages.overrideScope (
> -    self: super: {
> -      lxmf = super.lxmf.override {
> -        propagateRns = true;

Why was this there in the first place? That's the default.
