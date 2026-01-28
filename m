From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent{1,2}-assets: set pname
Date: Wed, 28 Jan 2026 01:34:44 +0000
Message-ID: <484202.rc2734492639@nixpkgs.nixlore.dev>
In-Reply-To: <484202.patch.aa97fec80028@nixpkgs.nixlore.dev>
References: <484202@nixpkgs.nixlore.dev> <484202.patch.aa97fec80028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484202#discussion_r2734492639
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dx/dxx-rebirth/assets.nix b/pkgs/by-name/dx/dxx-rebirth/assets.nix
> @@ -8,11 +8,9 @@
> [...]
>    generic =
>      ver: source:
> -    let
> -      pname = "descent${toString ver}";
> -    in
>      stdenv.mkDerivation rec {
>        name = "${pname}-assets-${version}";
> +      pname = "descent${toString ver}";

did you mean to get ride of name?
