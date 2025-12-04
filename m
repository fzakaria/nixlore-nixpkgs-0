From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use cmake build
Date: Thu, 04 Dec 2025 15:25:30 +0000
Message-ID: <467837.rc2589524084@nixpkgs.nixlore.dev>
In-Reply-To: <467837.rc2589481373@nixpkgs.nixlore.dev>
References: <467837@nixpkgs.nixlore.dev> <467837.rc2589481373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467837#discussion_r2589524084
X-GitHub-Login: khaneliman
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

I was confused, at first. But, remembered how it was building a submodule, as well. Could be more detailed though to remove the confusion
