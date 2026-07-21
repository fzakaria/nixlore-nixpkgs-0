From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ettercap: 0.8.4 release
Date: Tue, 21 Jul 2026 17:43:15 +0000
Message-ID: <492005.rc3624382649@nixpkgs.nixlore.dev>
In-Reply-To: <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev> <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005#discussion_r3624382649
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
> @@ -70,9 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DGTK3_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
>    ];
>  
> -  # TODO: Remove after the next release (0.8.4 should work without this):
> -  env.NIX_CFLAGS_COMPILE = toString [ "-I${harfbuzz.dev}/include/harfbuzz" ];
> -

Maybe remove these lines in the upgrade commit?
