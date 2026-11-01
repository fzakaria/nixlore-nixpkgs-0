From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Sun, 01 Nov 2026 00:12:37 +0000
Message-ID: <551828.rc4433791531@nixpkgs.nixlore.dev>
In-Reply-To: <551828.patch.c2cab2f146dd@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev> <551828.patch.c2cab2f146dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#discussion_r4433791531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -39,6 +39,9 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "libparse" ];
>  
> +  # Upstream ships this as "lln_libparse", not "libparse-python".

So you should change the attribute name and the pname to lln-libparse.
