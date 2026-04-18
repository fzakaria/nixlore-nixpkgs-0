From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sat, 18 Apr 2026 19:46:44 +0000
Message-ID: <510806.rc3105726988@nixpkgs.nixlore.dev>
In-Reply-To: <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3105726988
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    hash = "sha256-Dd6tabpSTh7IN9PLE4Zt/s1G7mNUwYfy+nEZpPTy8a8=";
> +  };
> +
> +  cargoHash = "sha256-lebSQPGnxW+3a7vWw3R7QYtHx04/DsRK/n8c/UT3FZo=";
> +
> +  # error: linker `aarch64-linux-gnu-gcc` not found
> +  postPatch = ''
> +    rm .cargo/config.toml

What in the config.toml is causing the error ?
Are they using a different linker that we could add as a dependency ?
