From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sun, 19 Apr 2026 08:44:13 +0000
Message-ID: <510806.rc3106520332@nixpkgs.nixlore.dev>
In-Reply-To: <510806.rc3105726988@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.rc3105726988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3106520332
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

I agree with not using an archictecture specific linker
