From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratatouille-lv2: init at 0.9.11
Date: Tue, 30 Jun 2026 07:06:28 +0000
Message-ID: <526514.rc3496803264@nixpkgs.nixlore.dev>
In-Reply-To: <526514.rc3384755577@nixpkgs.nixlore.dev>
References: <526514@nixpkgs.nixlore.dev> <526514.rc3384755577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526514#discussion_r3496803264
X-GitHub-Login: hatch01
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

I do not really know why, but it is not needed anymore; it works fine on my computer.
Probably that my sound setup was shady at the time I added this.
