From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Mon, 06 Oct 2025 02:44:06 +0000
Message-ID: <437798.rc2404829066@nixpkgs.nixlore.dev>
In-Reply-To: <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2404829066
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pkg-config,
> +  hyprlang,
> +  hyprutils,
> +  hyprland-qt-support,
> +  qt6,
> +  kdePackages,
> +}:
> +gcc14Stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Aren't we already past 14? Is this actually limited to 14, looks like upstream doesn't.
