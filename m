From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Thu, 05 Feb 2026 18:20:15 +0000
Message-ID: <487214.rc2770517631@nixpkgs.nixlore.dev>
In-Reply-To: <487214.rc2770174404@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev> <487214.rc2770174404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#discussion_r2770517631
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita-plugin-gmic/package.nix b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
> @@ -28,14 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    extra-cmake-modules
> -    libsForQt5.qttools
> +    kdePackages.extra-cmake-modules
> +    qt6.qttools
>    ];
>  
>    buildInputs = [
> +    curl

It complains about it not being found at build time, so presumably it's used for somethinig.
