From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:26:02 +0000
Message-ID: <442904.rc2352880607@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352880607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +          cp -r intel/* $out/var/lib/portmaster/intel/
> +        fi
> +
> +        # Install systemd service
> +        if [ -f "packaging/linux/portmaster.service" ]; then
> +          install -m644 packaging/linux/portmaster.service $out/usr/lib/systemd/system/
> +        elif [ -f "desktop/linux/portmaster.service" ]; then
> +          install -m644 desktop/linux/portmaster.service $out/usr/lib/systemd/system/

Those conditions should also go
