From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] uhd: 4.10.0.0 -> 4.11.0.0
Date: Fri, 25 Sep 2026 07:49:39 +0000
Message-ID: <566730.rc4102387682@nixpkgs.nixlore.dev>
In-Reply-To: <566730.patch.eabb98b070d4@nixpkgs.nixlore.dev>
References: <566730@nixpkgs.nixlore.dev> <566730.patch.eabb98b070d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566730#discussion_r4102387682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -57,20 +60,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    sha256 = "0b5hy1bjyhd5s2b98jdjfk8r7aa939z6jwfnpl5qqp4dvhiyc9bm";
>    };
>  
>    patches = [
> -    # Fixes detection of uhd for packages that depend on uhd, see:
> -    # https://github.com/EttusResearch/uhd/pull/939
> -    ./downstream-pkgs-boost1.89-fix.patch
> +    # https://github.com/protocolbuffers/protobuf/issues/18307

Could you write in the comment how come a closed protobuf issue requires a patch in uhd?
