From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rumno: 0-unstable-2025-08-13 -> 0.1.3
Date: Thu, 12 Mar 2026 23:44:05 +0000
Message-ID: <490033.rc2928073372@nixpkgs.nixlore.dev>
In-Reply-To: <490033.patch.270e0d971503@nixpkgs.nixlore.dev>
References: <490033@nixpkgs.nixlore.dev> <490033.patch.270e0d971503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490033#discussion_r2928073372
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
> @@ -11,21 +11,22 @@
> [...]
>    pango,
>    harfbuzz,
> +  gtk-layer-shell,
>    nix-update-script,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

The `finalAttrs` pattern is preferred over `rec`.
