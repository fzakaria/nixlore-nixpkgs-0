From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{ghidra-bridge,jfx-bridge,pyhidra}: drop
Date: Sun, 19 Apr 2026 13:16:34 +0000
Message-ID: <507105.rc3106880795@nixpkgs.nixlore.dev>
In-Reply-To: <507105.patch.36f3208413b6@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev> <507105.patch.36f3208413b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105#discussion_r3106880795
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -409,6 +411,7 @@ mapAliases {
>    pygls_2 = pygls; # added 2026-01-05
>    pygtk = throw "pygtk has been removed because it was not supported by python3"; # Added 2026-01-14
>    pyheif = throw "pyheif has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
> +  pyhidra = pyghidra; # Added 2026-04-05

Throwing here might be safer and less confusing as pyghidra is a different package on PyPI and apparently underwent some API changes ([changelog](https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.0.4_build/Ghidra/Features/PyGhidra/src/main/py/README.md#change-history)).
