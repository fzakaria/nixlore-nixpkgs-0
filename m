From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.smtml: 0.24.0 -> 0.25.0
Date: Sat, 18 Apr 2026 14:54:49 +0000
Message-ID: <510982.rc3105350849@nixpkgs.nixlore.dev>
In-Reply-To: <510982.rc3104203648@nixpkgs.nixlore.dev>
References: <510982@nixpkgs.nixlore.dev> <510982.rc3104203648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510982#discussion_r3105350849
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -30,19 +31,22 @@
> [...]
>    };
>  
>    minimalOCamlVersion = "4.14";
>  
>    nativeBuildInputs = [
>      menhir
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

i feel like we need a npv ratchet for this
