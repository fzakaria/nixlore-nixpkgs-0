From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Wed, 04 Feb 2026 12:43:36 +0000
Message-ID: <482632.rc2763827752@nixpkgs.nixlore.dev>
In-Reply-To: <482632.rc2763646020@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev> <482632.rc2763646020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#discussion_r2763827752
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -1,46 +1,74 @@
> [...]
> +    #libpng
> +    #zlib
> +    #curl
> +  ]
> +  ++
> +    # libpng-config is needed for the build on Darwin
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      libpng.dev

Done.
