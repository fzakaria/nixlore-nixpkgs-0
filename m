From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 16:14:16 +0000
Message-ID: <568738.rc4250120973@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4246867348@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4246867348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4250120973
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -288,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxrandr
>      fontconfig
>    ]
> -  ++ lib.optionals (atLeast11 && !atLeast21) [
> +  ++ lib.optionals (between "11" "22") [

Good catch
