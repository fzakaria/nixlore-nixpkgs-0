From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix wayland support
Date: Fri, 26 Sep 2025 08:18:40 +0000
Message-ID: <446250.rc2381328227@nixpkgs.nixlore.dev>
In-Reply-To: <446250.patch.0b34dae479ca@nixpkgs.nixlore.dev>
References: <446250@nixpkgs.nixlore.dev> <446250.patch.0b34dae479ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446250#discussion_r2381328227
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -47,12 +54,18 @@ rustPlatform.buildRustPackage {
> [...]
>    buildInputs = [
>      alsa-lib
>      udev
> -    xorg.libxcb
> +    libxcb
>      libxkbcommon
> +    shaderc
> +    stdenv.cc.cc

Why are you linking the compiler?
