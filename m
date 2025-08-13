From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Wed, 13 Aug 2025 06:38:04 +0000
Message-ID: <432526.rc2272220899@nixpkgs.nixlore.dev>
In-Reply-To: <432526.rc2271595330@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.rc2271595330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2272220899
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    fi
> +  '';
> +
> +  meta = {
> +    description = "Math classes and functions for robot applications";
> +    homepage = "https://gazebosim.org/home";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;

I think so.
