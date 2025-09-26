From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix wayland support
Date: Fri, 26 Sep 2025 15:37:54 +0000
Message-ID: <446250.rc2382776115@nixpkgs.nixlore.dev>
In-Reply-To: <446250.rc2381328227@nixpkgs.nixlore.dev>
References: <446250@nixpkgs.nixlore.dev> <446250.rc2381328227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446250#discussion_r2382776115
X-GitHub-Login: eclairevoyant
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

I'm not, I'm linking libgcc. I'll add a comment in the code.
