From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesetter: init at 0.5.0
Date: Tue, 11 Nov 2025 23:54:28 +0000
Message-ID: <460671.rc2516216341@nixpkgs.nixlore.dev>
In-Reply-To: <460671.patch.ccaa0205bcac@nixpkgs.nixlore.dev>
References: <460671@nixpkgs.nixlore.dev> <460671.patch.ccaa0205bcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460671#discussion_r2516216341
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  env.OPENSSL_NO_VENDOR = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A minimalist, local-first Typst editor";

Not start with the definite or an indefinite article.
