From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Mon, 10 Nov 2025 04:23:54 +0000
Message-ID: <459070.rc2508669889@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r2508669889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251110042354.SWePQGuONafviiVe-NmahT6KdP_IhECDbD7IR3CFdj4@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXext
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libXxf86vm

```suggestion
    libX11
    libXcursor
    libXext
    libXi
    libXrandr
    libXrender
    libXtst
    libXxf86vm
```
