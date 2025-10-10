From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-desktopeditors-unwrapped: init at 9.0.4
Date: Fri, 10 Oct 2025 18:19:39 +0000
Message-ID: <431070.rc2421576878@nixpkgs.nixlore.dev>
In-Reply-To: <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev> <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070#discussion_r2421576878
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      xorg.libXdamage
> +      xorg.libXext
> +      xorg.libXfixes
> +      xorg.libXi
> +      xorg.libXrandr
> +      xorg.libXrender
> +      xorg.libXScrnSaver
> +      xorg.libXtst

Nitpick.  It's probably better to just put the xorg libs as inputs, as they are available at the top level.
