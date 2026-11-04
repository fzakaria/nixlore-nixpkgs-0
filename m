From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 15:58:32 +0000
Message-ID: <583190.rc4469896993@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468632818@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468632818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4469896993
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  propagatedBuildInputs = [ ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "CORRADE_BUILD_TESTS" true)
> +  ];
> +
> +  doCheck = true;
> +  postPatch = ''

I don't think I can, I'm disabling some sub-tests here and corrade uses its own test framework.
