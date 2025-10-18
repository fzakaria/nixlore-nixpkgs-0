From: "carlostome" <carlostome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Sat, 18 Oct 2025 07:29:16 +0000
Message-ID: <452961.rc2441738078@nixpkgs.nixlore.dev>
In-Reply-To: <452961.rc2440603294@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.rc2440603294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2441738078
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -27,7 +27,7 @@ let
>  
>        lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
>  
> -      agda = withPackages [ ];
> +      "${Agda.meta.mainProgram}" = withPackages [ ];

Not really. I will revert it back.
