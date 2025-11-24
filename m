From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Mon, 24 Nov 2025 11:55:34 +0000
Message-ID: <455502.rc2556018053@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2556018053
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
> +  ];
> +  buildInputs = [
> +    nodejs

If we run build scripts using node this should probably be in both buildInputs and nativeBuildInputs.
