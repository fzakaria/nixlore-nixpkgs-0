From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: 5.1.19 -> 5.1.21
Date: Fri, 26 Jun 2026 18:37:52 +0000
Message-ID: <535608.rc3483414280@nixpkgs.nixlore.dev>
In-Reply-To: <535608.patch.302ba13a7178@nixpkgs.nixlore.dev>
References: <535608@nixpkgs.nixlore.dev> <535608.patch.302ba13a7178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535608#discussion_r3483414280
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
> @@ -61,13 +61,15 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake
> +    kdePackages.plasma-wayland-protocols

Why do we need it in both places?
