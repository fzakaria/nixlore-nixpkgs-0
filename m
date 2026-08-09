From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:37:34 +0000
Message-ID: <548582.rc3744992496@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3744992496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -79,6 +67,27 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  # The 'cython' derivation has version '0.29.37.1' but .dist-info/METADATA specifies version '0.29.37'.

Let's package 0.29.37 instead: https://github.com/cython/cython/compare/0.29.37...0.29.37.1
