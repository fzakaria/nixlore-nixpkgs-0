From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wawa: init at 0.1.0
Date: Wed, 14 Oct 2026 23:21:23 +0000
Message-ID: <543854.rc4277321621@nixpkgs.nixlore.dev>
In-Reply-To: <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
References: <543854@nixpkgs.nixlore.dev> <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543854#discussion_r4277321621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wawa/package.nix b/pkgs/by-name/wa/wawa/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "PREFIX=$(out)"
> +    "WAYLAND_SCANNER=wayland-scanner"
> +  ];
> +
> +  meta = {
> +    description = "Distinctive simpler wlroots wallpaper setter";
> +    longDescription = ''
> +      A simple, hackable, and distinctive Wayland wallpaper setter utilizing stb_image that targets wlr-layer-shell supported compositors, featuring tiling, spreading across monitors, along with fill, fit and stretching the wallpaper, with less SLOC than your average wallpaper setter.

```suggestion
      A simple, hackable, and distinctive Wayland wallpaper setter utilizing stb_image that
      targets wlr-layer-shell supported compositors, featuring tiling, spreading across monitors,
      along with fill, fit and stretching the wallpaper, with less SLOC than your average wallpaper setter.
```
