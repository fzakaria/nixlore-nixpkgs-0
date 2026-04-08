From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anthy-unicode: init at 1.0.0.20260213 and replace anthy
Date: Wed, 08 Apr 2026 23:02:27 +0000
Message-ID: <498882.rc3054623931@nixpkgs.nixlore.dev>
In-Reply-To: <498882.patch.c7befda24190@nixpkgs.nixlore.dev>
References: <498882@nixpkgs.nixlore.dev> <498882.patch.c7befda24190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498882#discussion_r3054623931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy-unicode/package.nix b/pkgs/by-name/an/anthy-unicode/package.nix
> @@ -49,8 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    sha256 = "0ism4zibcsa5nl77wwi12vdsfjys3waxcphn1p5s7d0qy1sz0mnj";
> +  src = fetchFromGitHub {
> +    owner = "fujiwarat";
> +    repo = "anthy-unicode";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-lyd6cvuddQa535ZXhng6iQbP9cwfPXWXBEsqOEsjkHI=";
>    };
>  })

And those go away
