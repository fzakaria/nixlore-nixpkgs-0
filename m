From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 30 Aug 2026 18:02:19 +0000
Message-ID: <547296.rc3890119382@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc3889605089@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc3889605089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r3890119382
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        --suffix PATH : "${
> +          lib.makeBinPath [
> +            _7zz
> +            bash
> +            glib # gio, gdbus
> +            python3Packages.python
> +            xdg-utils # xdg-open, xdg-mime, xdg-settings
> +          ]

I was quickly checking GitHub. Looked through repo found the references. I'll add it in, thanks.
