From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mignon-icon-theme: init at 2025-09-22
Date: Sat, 13 Sep 2025 06:57:01 +0000
Message-ID: <442500.rc2345962627@nixpkgs.nixlore.dev>
In-Reply-To: <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
References: <442500@nixpkgs.nixlore.dev> <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442500#discussion_r2345962627
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    hicolor-icon-theme
> +    adwaita-icon-theme
> +    kdePackages.breeze-icons
> +  ];
> +
> +  dontBuild = true;
> +  dontDropIconThemeCache = true;
> +  dontWrapQtApps = true;

```suggestion
```
irrelevant, because only `wrapQtAppsHook` is aware of this setting, and it's not used here
