From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 04:11:17 +0000
Message-ID: <477027.rc2660235031@nixpkgs.nixlore.dev>
In-Reply-To: <477027.patch.8c669fad1e00@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev> <477027.patch.8c669fad1e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#discussion_r2660235031
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkermit/package.nix b/pkgs/by-name/gk/gkermit/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-GfmsANeyMNCoQZKKJWdiaTY8KSWvwj5icEzeUW/Bq70=";
> +  };
> +
> +  unpackPhase = ''
> +    mkdir -p src
> +    pushd src
> +    tar xvzf $src
> +  '';

just use `fetchzip` here, no need to write a manual unpack.
