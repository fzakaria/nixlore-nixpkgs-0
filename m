From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.woob: replace python-jose with pyjwt
Date: Sat, 21 Nov 2026 10:32:18 +0000
Message-ID: <590691.rc4652031485@nixpkgs.nixlore.dev>
In-Reply-To: <590691.rc4651964835@nixpkgs.nixlore.dev>
References: <590691@nixpkgs.nixlore.dev> <590691.rc4651964835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590691#discussion_r4652031485
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -36,6 +36,16 @@ buildPythonPackage (finalAttrs: {
>  
>    build-system = [ setuptools ];
>  
> +  # python-jose is marked insecure and only used to read unverified claims

makes sense, pushed
