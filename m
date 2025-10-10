From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-desktopeditors-unwrapped: init at 9.0.4
Date: Fri, 10 Oct 2025 18:20:40 +0000
Message-ID: <431070.rc2421580752@nixpkgs.nixlore.dev>
In-Reply-To: <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev> <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070#discussion_r2421580752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    pname = "onlyoffice-desktopeditors";
> +    version = "9.0.4";
> +    minor = null;
> +    src = fetchurl {
> +      url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
> +      hash = "sha256-wO4t9lE7gHmu41/Q2lYHVZu/oFwaBLY2BndomaFdYho=";
> +    };
> +

Does it build with `strictDeps = true;`?
