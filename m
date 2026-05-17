From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 17 May 2026 08:36:49 +0000
Message-ID: <521006.rc3254297816@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3253700339@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3253700339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3254297816
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,66 +9,89 @@
> [...]
>      rev = finalAttrs.version;
> -    hash = "sha256-wQ4gd9+9YU92WGRMjSiF/zLCGxhaSl8s22pH1jr+Mm0=";
> +    hash = "sha256-JbwBnv+vaSyeFd8FKAgLeYNBELAsloUIPwd1ed2ogaI=";
>    };
>  
>    nativeBuildInputs = [
>      pkg-config
>      glib

That's true, I have enabled `strictDeps` for the package to ensure nothing is missing
