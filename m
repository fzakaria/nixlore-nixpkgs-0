From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 27 Aug 2026 15:14:46 +0000
Message-ID: <556957.rc3873103362@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3873103362
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";
> +  };
> +
> +  meta = {
> +    description = "Transparent Material Design theme for GNOME/GTK based desktop environments";
> +    homepage = "https://github.com/ckissane/materia-theme-transparent";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.all;
```
Nit: themes are cross-platform
