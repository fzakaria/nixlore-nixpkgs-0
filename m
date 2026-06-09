From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Tue, 09 Jun 2026 21:16:16 +0000
Message-ID: <513111.rc3383901359@nixpkgs.nixlore.dev>
In-Reply-To: <513111.patch.34dc50acae62@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev> <513111.patch.34dc50acae62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111#discussion_r3383901359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xr-chaperone/package.nix b/pkgs/by-name/xr/xr-chaperone/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  runtimeDependencies = [
> +    libxkbcommon
> +  ];
> +
> +  postInstall = ''
> +    install -m 444 -D resources/xr-chaperone.desktop $out/share/applications/${finalAttrs.pname}.desktop
> +    install -m 444 -D resources/xr-chaperone.png $out/share/icons/hicolor/256x256/apps/${finalAttrs.pname}.png
> +    install -m 444 -D resources/xr-chaperone.svg $out/share/icons/hicolor/scalable/apps/${finalAttrs.pname}.svg

```suggestion
    install -m 444 -D resources/xr-chaperone.desktop $out/share/applications/xr-chaperone.desktop
    install -m 444 -D resources/xr-chaperone.png $out/share/icons/hicolor/256x256/apps/xr-chaperone.png
    install -m 444 -D resources/xr-chaperone.svg $out/share/icons/hicolor/scalable/apps/xr-chaperone.svg
```

that's an anti pattern
