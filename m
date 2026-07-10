From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Fri, 10 Jul 2026 23:15:48 +0000
Message-ID: <540070.rc3562475050@nixpkgs.nixlore.dev>
In-Reply-To: <540070.patch.e0a2fcdc771f@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.patch.e0a2fcdc771f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3562475050
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
> @@ -1,75 +1,110 @@
> [...]
> +    ps.pillow
> +    ps.psycopg2
> +    ps.setuptools
> +    ps.webrtcvad
> +  ]);
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Is there any reason for us not to use `python313Packages.buildPythonApplication`?
