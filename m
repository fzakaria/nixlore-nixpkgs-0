From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: cleanup and properly fix vscodium
Date: Sat, 22 Aug 2026 19:45:56 +0000
Message-ID: <549004.rc3836864220@nixpkgs.nixlore.dev>
In-Reply-To: <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev> <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004#discussion_r3836864220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -315,23 +337,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "Education"
> +        "Science"
> +        "Math"
> +      ];
> +    })
> +  ];
>  
>    meta = {

meta should come after passthru. I just searched for it for 3 minutes where it is...
