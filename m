From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Wed, 15 Jul 2026 08:07:24 +0000
Message-ID: <539572.rc3585527974@nixpkgs.nixlore.dev>
In-Reply-To: <539572.rc3572902068@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev> <539572.rc3572902068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#discussion_r3585527974
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
> @@ -16,17 +16,17 @@ let
> [...]
> +        }
> +    }
> +  '';
>  in
>  stdenvNoCC.mkDerivation rec {
> -  version = "3.0.12";
>    pname = "minion";
> +  version = "3.0.12";

It just looked cleaner this way (I've seen a lot of other packages having the same style), but I could just revert it quickly if you'd like it!
