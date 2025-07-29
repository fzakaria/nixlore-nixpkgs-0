From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 13:38:48 +0000
Message-ID: <429347.rc2239869022@nixpkgs.nixlore.dev>
In-Reply-To: <429347.patch.2d69c7882c54@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev> <429347.patch.2d69c7882c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#discussion_r2239869022
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesium-image-compressor/package.nix b/pkgs/by-name/ca/caesium-image-compressor/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Lymphatus";
> +    repo = "caesium-image-compressor";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uzDbi6J18BVccm9d8yhLRPPJXdt7parwE19zOfCAwnY=";
> +  };
> +

add strictDeps = true;
