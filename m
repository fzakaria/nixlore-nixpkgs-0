From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: 0.17.0 -> 0.21.0
Date: Mon, 02 Nov 2026 15:47:53 +0000
Message-ID: <581703.rc4444457607@nixpkgs.nixlore.dev>
In-Reply-To: <581703.patch.bb3a6f02160a@nixpkgs.nixlore.dev>
References: <581703@nixpkgs.nixlore.dev> <581703.patch.bb3a6f02160a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581703#discussion_r4444457607
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
> @@ -38,30 +36,30 @@ let
> [...]
>  
>    cargoBuildFlags = [
>      "--package=vectorcraft"
>      "--package=vectorcraft-cli"
>    ];
>  
> +  env = {
> +    CRAFT_FONTS_DIR = "${craft-fonts}";

```suggestion
    CRAFT_FONTS_DIR = craft-fonts;
```

(Optional) Small nit: `CRAFT_FONTS_DIR = craft-fonts;` works without the interpolation.
