From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change Plymouth logo to new URL and hash
Date: Thu, 27 Nov 2025 01:34:35 +0000
Message-ID: <465328.rc2566919143@nixpkgs.nixlore.dev>
In-Reply-To: <465328.patch.e6e758d92082@nixpkgs.nixlore.dev>
References: <465328@nixpkgs.nixlore.dev> <465328.patch.e6e758d92082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465328#discussion_r2566919143
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -156,8 +156,8 @@ in
>          defaultText = literalExpression ''"''${pkgs.nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake-white.png"'';
>          example = literalExpression ''
>            pkgs.fetchurl {
> -            url = "https://nixos.org/logo/nixos-hires.png";
> -            sha256 = "1ivzgd7iz0i06y36p8m5w48fd8pjqwxhdaavc0pxs7w1g7mcy5si";
> +            url = "https://brand.nixos.org/logos/nixos-logo-default-gradient-white-regular-horizontal-recommended.svg";
> +            sha256 = "sha256-zCQDqFrqkJu/so4rCoblYJHEkPR8KiE1C1cKf7xqGZo=";

```suggestion
            hash = "sha256-zCQDqFrqkJu/so4rCoblYJHEkPR8KiE1C1cKf7xqGZo=";
```
