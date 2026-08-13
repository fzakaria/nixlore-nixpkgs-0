From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xroar: init at 1.13.0.dev-unstable-2026-08-07
Date: Thu, 13 Aug 2026 17:22:19 +0000
Message-ID: <552319.rc3777575775@nixpkgs.nixlore.dev>
In-Reply-To: <552319.patch.f59f0a140820@nixpkgs.nixlore.dev>
References: <552319@nixpkgs.nixlore.dev> <552319.patch.f59f0a140820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552319#discussion_r3777575775
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xroar/package.nix b/pkgs/by-name/xr/xroar/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  autoconf,
> +  automake,
> +  autogen,
> +  pulseaudio,
> +  libpng,
> +  gtk3,
> +  gdk-pixbuf,
> +  gsettings-desktop-schemas,

```suggestion
  gsettings-desktop-schemas,
  versionCheckHook,
```
