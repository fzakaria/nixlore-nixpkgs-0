From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-bright: init at 5.527
Date: Tue, 21 Oct 2025 03:38:41 +0000
Message-ID: <453679.rc2446642353@nixpkgs.nixlore.dev>
In-Reply-To: <453679.rc2445527835@nixpkgs.nixlore.dev>
References: <453679@nixpkgs.nixlore.dev> <453679.rc2445527835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453679#discussion_r2446642353
X-GitHub-Login: ghost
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

Done.
