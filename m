From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 15:27:41 +0000
Message-ID: <562613.rc3996665570@nixpkgs.nixlore.dev>
In-Reply-To: <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996665570
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -89,16 +80,17 @@ let
> [...]
>      repo = "tuwunel";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-F9zmYanxCZjXBCh3GvSBiPQC6OFyugThq88MLvhLOyA=";
> +    hash = "sha256-MBHChIMNLrP7u8ECRroGiniRGtZGArrpRPfAdkOaOXg=";
>    };
>  
> -  cargoHash = "sha256-TT+dGr3DD9aPWYDxLTYPK0aZpQu64Ja8z+dJJmZQho8=";
> +  cargoTestCommand = "cargo test --lib --bins";

Could you add a comment explaining why we needed to change `cargoTestCommand`, please?
