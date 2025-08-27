From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artix-games-launcher: init at 2.20
Date: Wed, 27 Aug 2025 06:18:06 +0000
Message-ID: <437315.rc2302967289@nixpkgs.nixlore.dev>
In-Reply-To: <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev> <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315#discussion_r2302967289
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ...
> +}:
> +let
> +  pname = "artix-games-launcher";
> +  version = "2.20";
> +  src = fetchurl {
> +    url = "https://launch.artix.com/latest/Artix_Games_Launcher-x86_64.AppImage";
> +    sha256 = "sha256-8eVXOm5g92wErWa6lbTXrCL04MWYlObjonHJk+oUI3E=";

```suggestion
    hash = "sha256-8eVXOm5g92wErWa6lbTXrCL04MWYlObjonHJk+oUI3E=";
```
