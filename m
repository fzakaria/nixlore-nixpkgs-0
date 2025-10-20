From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-bright: init at 5.527
Date: Mon, 20 Oct 2025 16:29:11 +0000
Message-ID: <453679.rc2445527835@nixpkgs.nixlore.dev>
In-Reply-To: <453679.patch.c75968247547@nixpkgs.nixlore.dev>
References: <453679@nixpkgs.nixlore.dev> <453679.patch.c75968247547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453679#discussion_r2445527835
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-bright/package.nix b/pkgs/by-name/lx/lxgw-bright/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  p7zip,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

replace `rec` with `finalAttrs` or `let` ... `in`
