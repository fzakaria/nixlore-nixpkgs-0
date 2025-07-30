From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: do not use dark blue in dark background palette
Date: Wed, 30 Jul 2025 17:55:24 +0000
Message-ID: <429635.rc2243471389@nixpkgs.nixlore.dev>
In-Reply-To: <429635.rc2243257697@nixpkgs.nixlore.dev>
References: <429635@nixpkgs.nixlore.dev> <429635.rc2243257697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429635#discussion_r2243471389
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -26,6 +26,16 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> +    (fetchurl {
> +      name = "color-assume-background-is-dark-if-unknown.patch";
> +      url = "https://git.kernel.org/pub/scm/network/iproute2/iproute2-next.git/patch/?id=cc0f1109d2864686180ba2ce6fba5fcb3bf437bf";
> +      hash = "sha256-Isq6ehtYCpqyLpOU94IUHD/9nH2UFm8zuRIZbnO9ikg=";
> +    })
> +    (fetchurl {

Fixed.
