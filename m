From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratatouille-lv2: init at 0.9.11
Date: Wed, 10 Jun 2026 00:51:31 +0000
Message-ID: <526514.rc3384755577@nixpkgs.nixlore.dev>
In-Reply-To: <526514.patch.1a551cb15cb8@nixpkgs.nixlore.dev>
References: <526514@nixpkgs.nixlore.dev> <526514.patch.1a551cb15cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526514#discussion_r3384755577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratatouille-lv2/package.nix b/pkgs/by-name/ra/ratatouille-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "STRIP=:"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Ratatouille/makefile \
> +      --replace-fail "-flto=auto" ""
> +
> +    substituteInPlace Ratatouille/standalone/xpa.h \

Should we not upstream this?
