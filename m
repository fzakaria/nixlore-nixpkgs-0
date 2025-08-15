From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 06:58:23 +0000
Message-ID: <433895.rc2278421408@nixpkgs.nixlore.dev>
In-Reply-To: <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2278421408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    gdk-pixbuf
> +    glib
> +    adwaita-icon-theme
> +    gtk4
> +    libadwaita
> +    openssl
> +    rustPlatform.bindgenHook
> +  ];

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    appstream
    appstream-glib
    cargo
    clippy
    gettext
    git
    meson
    ninja
    pkg-config
    rustc
    rustPlatform.cargoSetupHook
    wrapGAppsHook4
    desktop-file-utils
  ];

  buildInputs = [
    polkit
    gdk-pixbuf
    glib
    adwaita-icon-theme
    gtk4
    libadwaita
    openssl
    rustPlatform.bindgenHook
  ];
```

```nix
strictDeps = true;
```
