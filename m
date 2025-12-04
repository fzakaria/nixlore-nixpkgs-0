From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use cmake build
Date: Thu, 04 Dec 2025 15:14:37 +0000
Message-ID: <467837.rc2589481373@nixpkgs.nixlore.dev>
In-Reply-To: <467837.patch.eb7fc22ff933@nixpkgs.nixlore.dev>
References: <467837@nixpkgs.nixlore.dev> <467837.patch.eb7fc22ff933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467837#discussion_r2589481373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -126,12 +128,13 @@ customStdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      hyprwayland-scanner
>      makeWrapper
> +    cmake
> +    # meson + ninja for hyprland-protocols

I do not understand this comment
