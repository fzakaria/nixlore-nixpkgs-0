From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palettum: init at 0.6.1
Date: Tue, 29 Jul 2025 03:11:41 +0000
Message-ID: <428795.rc2238307063@nixpkgs.nixlore.dev>
In-Reply-To: <428795.rc2233856822@nixpkgs.nixlore.dev>
References: <428795@nixpkgs.nixlore.dev> <428795.rc2233856822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428795#discussion_r2238307063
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

https://github.com/arrowpc/palettum/blob/46a75935552925154d0da52625d5ce23a0f53e08/Cargo.toml#L26
