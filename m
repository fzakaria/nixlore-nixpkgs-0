From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:27:22 +0000
Message-ID: <442904.rc2352884299@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352884299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +        mkdir -p $out/usr/lib/portmaster
> +        mkdir -p $out/usr/lib/systemd/system
> +        mkdir -p $out/var/lib/portmaster/intel
> +        mkdir -p $out/share/applications
> +        mkdir -p $out/share/icons/hicolor/{16x16,32x32,48x48,64x64,128x128,256x256,512x512}/apps
> +        mkdir -p $out/share/autostart
> +
> +        # Install Go binaries

```suggestion
        mkdir -p $out/bin $out/usr/lib/portmaster $out/usr/lib/systemd/system \
          $out/var/lib/portmaster/intel $out/share/applications $out/share/autostart \
          $out/share/icons/hicolor/{16x16,32x32,48x48,64x64,128x128,256x256,512x512}/apps

```
