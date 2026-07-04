From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Sat, 04 Jul 2026 22:30:34 +0000
Message-ID: <528494.rc3523942559@nixpkgs.nixlore.dev>
In-Reply-To: <528494.patch.07feee855f1d@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev> <528494.patch.07feee855f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#discussion_r3523942559
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
> @@ -53,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals tclBindings [ tcl ];
>  
> +  preConfigure = ''

Add `autoreconfHook` to `nativeBuildInputs` instead.
