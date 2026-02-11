From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flet: fix build
Date: Wed, 11 Feb 2026 06:10:59 +0000
Message-ID: <489062.rc2791578644@nixpkgs.nixlore.dev>
In-Reply-To: <489062.patch.d6f5353ebdff@nixpkgs.nixlore.dev>
References: <489062@nixpkgs.nixlore.dev> <489062.patch.d6f5353ebdff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489062#discussion_r2791578644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -53,6 +65,7 @@ buildPythonPackage rec {
>       # nerf out nagging about pip
>      echo "$_flet_version" > src/flet/version.py
>      echo "$_flet_utils_pip" >> src/flet/utils/pip.py
> +    chmod -R +w ../..

Why?
