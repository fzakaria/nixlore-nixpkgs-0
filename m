From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.22.0 -> 3.29.0
Date: Sun, 27 Sep 2026 17:01:25 +0000
Message-ID: <567449.rc4116176558@nixpkgs.nixlore.dev>
In-Reply-To: <567449.patch.ecab9e509637@nixpkgs.nixlore.dev>
References: <567449@nixpkgs.nixlore.dev> <567449.patch.ecab9e509637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567449#discussion_r4116176558
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -88,9 +85,9 @@ let
>          esch
>        ];
>      };
> -  };
> +  });
>  
> -  python = python3;
> +  python = python314;

Does it not build with `python3`?
