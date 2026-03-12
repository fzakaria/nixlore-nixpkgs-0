From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] surfshark: init
Date: Thu, 12 Mar 2026 00:29:57 +0000
Message-ID: <498676.rc2921644014@nixpkgs.nixlore.dev>
In-Reply-To: <498676.patch.a54244d311db@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev> <498676.patch.a54244d311db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676#discussion_r2921644014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    expat
> +    libxkbcommon
> +    alsa-lib
> +    libnotify
> +    mesa
> +    vulkan-loader
> +  ]
> +  ++ xorgDeps;

```suggestion
  deps = [
    glib
    nss
    nspr
    at-spi2-atk
    cups
    libdrm
    gtk3
    pango
    cairo
    libgbm
    expat
    libxkbcommon
    alsa-lib
    libnotify
    mesa
    vulkan-loader
    libx11
    libxcb
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxrandr
    libxtst
  ];
```
