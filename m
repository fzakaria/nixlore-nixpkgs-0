From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frezze: init at 0.1.3
Date: Wed, 15 Oct 2025 00:17:29 +0000
Message-ID: <450501.rc2430812501@nixpkgs.nixlore.dev>
In-Reply-To: <450501.rc2430777771@nixpkgs.nixlore.dev>
References: <450501@nixpkgs.nixlore.dev> <450501.rc2430777771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450501#discussion_r2430812501
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frezze/package.nix b/pkgs/by-name/fr/frezze/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "frezze";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zJi0cTh60vyiQ9SDKl9IVmaAbdyJmOv2eJc+LA9oFlk=";
> +  };
> +
> +  cargoHash = "sha256-jnEaC5X7NqTucWIX94txhDaSSos2t74v+jAYZKzyVdg=";
> +
> +  passthru.updateScript = nix-update-script { };

ohh okayokay sorry didn't know
