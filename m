From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 13:06:35 +0000
Message-ID: <438559.rc2311934739@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311933126@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311933126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311934739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -13,7 +13,7 @@
>  #
>  {
>    system ? builtins.currentSystem,
> -  nixpkgs ? null,
> +  nixpkgs ? ./.,

> I guess this is only helpful for local work and CI explicitly provides a `nixpkgs` argument?

Correct!
