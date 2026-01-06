From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Tue, 06 Jan 2026 13:35:36 +0000
Message-ID: <477199.rc2664950163@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2664950163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      # Install icons (Linux only)
> +      mkdir -p $out/share/icons/hicolor/48x48/apps
> +      mkdir -p $out/share/icons/hicolor/256x256/apps
> +      cp build_linux/icon48/espotek-labrador.png $out/share/icons/hicolor/48x48/apps/
> +      cp build_linux/icon256/espotek-labrador.png $out/share/icons/hicolor/256x256/apps/
> +
> +      # Install desktop file (Linux only)

```suggestion
```
