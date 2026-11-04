From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 15:58:51 +0000
Message-ID: <583190.rc4469900761@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468642388@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468642388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4469900761
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    hash = "sha256-Jm11HY+Hyyf8KG4ET9IC2hEn1jLv0e4SZGo8dA5PYO8=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "CORRADE_BUILD_TESTS" true)

Oh that's smart :)
