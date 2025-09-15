From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaitaistruct: 0.10 -> 0.11
Date: Mon, 15 Sep 2025 23:00:26 +0000
Message-ID: <442840.rc2350289362@nixpkgs.nixlore.dev>
In-Reply-To: <442840.rc2348872371@nixpkgs.nixlore.dev>
References: <442840@nixpkgs.nixlore.dev> <442840.rc2348872371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442840#discussion_r2350289362
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaitaistruct/default.nix b/pkgs/development/python-modules/kaitaistruct/default.nix
> @@ -18,17 +18,17 @@ let
> [...]
> -    hash = "sha256-oETe4pFz1q+6zye8rDna+JtlTdQYz6AJq4LZF4qa5So=";
> +    hash = "sha256-BT7nZCiOeLjlOs90jpczJorL1Xm42CpCexgFRTYl10s=";
>    };
>  
>    preBuild = ''
>      ln -s ${kaitai_compress}/python/kaitai kaitai
> -    sed '32ipackages = kaitai/compress' -i setup.cfg
> +    sed '40ipackages = kaitai/compress' -i setup.cfg

@SuperSandro2000 Good point. I have added a patch instead of using the `sed` command. This should be more robust.
