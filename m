From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Sat, 16 Aug 2025 17:10:12 +0000
Message-ID: <432987.rc2280511367@nixpkgs.nixlore.dev>
In-Reply-To: <432987.rc2280504018@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.rc2280504018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2280511367
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    inherit (qrcodegen.meta)
> +      description
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +  };

Not exactly. We don't want meta.position and the like. It's better to redefine it and hand pick what we need
