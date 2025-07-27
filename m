From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palettum: init at 0.6.1
Date: Sun, 27 Jul 2025 08:16:33 +0000
Message-ID: <428795.rc2233856822@nixpkgs.nixlore.dev>
In-Reply-To: <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
References: <428795@nixpkgs.nixlore.dev> <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428795#discussion_r2233856822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palettum/package.nix b/pkgs/by-name/pa/palettum/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      Palettum is a web app and CLI tool that lets you recolor images,
> +      GIFs, and videos with any custom palette of your choosing. It
> +      lets you apply any custom palette by either snapping each pixel
> +      to its closest color (ideal for pixel-art styles), or blending
> +      the palette as a filter for a smoother effect.
> +    '';
> +    homepage = "https://github.com/arrowpc/palettum";
> +    license = lib.licenses.agpl3Plus;

```suggestion
    license = lib.licenses.agpl3Only;
```
