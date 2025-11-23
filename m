From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-schema-diff: init at 1.0.2, add maintainer
Date: Sun, 23 Nov 2025 20:55:10 +0000
Message-ID: <451729.rc2554317718@nixpkgs.nixlore.dev>
In-Reply-To: <451729.rc2553767499@nixpkgs.nixlore.dev>
References: <451729@nixpkgs.nixlore.dev> <451729.rc2553767499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451729#discussion_r2554317718
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg-schema-diff/package.nix b/pkgs/by-name/pg/pg-schema-diff/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "pg-schema-diff";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-u0niTTqrzsI4u0OGY5qkgbitadcbEK/ElFGnPJsEMwo=";
> +  };
> +
> +  vendorHash = "sha256-Hs3xrGP8eJwW3rQ9nViB9sqC8spjHV6rCoy1u/SYHak=";
> +
> +  # Errors with `postgres executable not found in path`

fixed, thanks!
