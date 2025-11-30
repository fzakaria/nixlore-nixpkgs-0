From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 00:08:46 +0000
Message-ID: <466404.rc2573260662@nixpkgs.nixlore.dev>
In-Reply-To: <466404.patch.109b32fd3757@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev> <466404.patch.109b32fd3757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#discussion_r2573260662
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    mainProgram = "uzdoom";
> +    longDescription = ''
> +      UZDoom is a feature centric port for all Doom engine games, based on
> +      GZDoom, adding an advanced renderer and powerful scripting capabilities
> +    '';
> +    license = lib.licenses.gpl3Plus;
> +    platforms = with lib.platforms; linux ++ darwin;
> +    maintainers = with lib.maintainers; [ Gliczy ];

```suggestion
    maintainers = with lib.maintainers; [ 
      Gliczy
      keenanweaver
    ];
```
nit: please add me as a maintainer!
