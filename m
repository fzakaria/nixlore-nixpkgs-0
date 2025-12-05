From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use cmake build
Date: Fri, 05 Dec 2025 03:38:40 +0000
Message-ID: <467837.rc2591297397@nixpkgs.nixlore.dev>
In-Reply-To: <467837.rc2589481373@nixpkgs.nixlore.dev>
References: <467837@nixpkgs.nixlore.dev> <467837.rc2589481373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467837#discussion_r2591297397
X-GitHub-Login: JohnRTitor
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

Can we move that to CMAKE as well?
