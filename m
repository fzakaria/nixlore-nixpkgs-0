From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows11-fonts: init at 10.0.26300.9457
Date: Sun, 15 Nov 2026 15:23:38 +0000
Message-ID: <588621.rc4578988467@nixpkgs.nixlore.dev>
In-Reply-To: <588621@nixpkgs.nixlore.dev>
References: <588621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588621#discussion_r4578988467
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -488,6 +488,17 @@ let
> [...]
> +      description = ''
> +        If the Microsoft Windows license terms have been accepted. Packages that extract
> +        files from Windows installation media, such as `windows11-fonts`, require it.
> +
> +        Please read https://www.microsoft.com/useterms and enable this config if you accept.
> +      '';
> +    };
> +

We don't want yet another config option for accept license, please just use unfree and a custom `lib.licenses.mkLicense`.
