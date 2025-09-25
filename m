From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: Don't add python dependency by default
Date: Thu, 25 Sep 2025 11:48:27 +0000
Message-ID: <445799.rc2378821541@nixpkgs.nixlore.dev>
In-Reply-To: <445799.rc2378803323@nixpkgs.nixlore.dev>
References: <445799@nixpkgs.nixlore.dev> <445799.rc2378803323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445799#discussion_r2378821541
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -55,8 +55,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    outputs = [
> -    "out"
>      "dev"
> +    "out"

thx done
