From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: 1.35.2 -> 1.36.0
Date: Mon, 06 Apr 2026 16:20:45 +0000
Message-ID: <495736.rc3040426874@nixpkgs.nixlore.dev>
In-Reply-To: <495736.patch.3f8d7bb84ab1@nixpkgs.nixlore.dev>
References: <495736@nixpkgs.nixlore.dev> <495736.patch.3f8d7bb84ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495736#discussion_r3040426874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubelogin-oidc/package.nix b/pkgs/by-name/ku/kubelogin-oidc/package.nix
> @@ -1,18 +1,18 @@
> [...]
>    lib,
> -  buildGoModule,
> +  buildGo126Module,
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo126Module (finalAttrs: {

That is the default by now, please switch back.
