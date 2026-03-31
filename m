From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: 0.30.5 -> 0.31.1
Date: Tue, 31 Mar 2026 01:05:38 +0000
Message-ID: <504828.rc3012917582@nixpkgs.nixlore.dev>
In-Reply-To: <504828.patch.ceba8441e1a0@nixpkgs.nixlore.dev>
References: <504828@nixpkgs.nixlore.dev> <504828.patch.ceba8441e1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504828#discussion_r3012917582
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
> @@ -26,35 +26,32 @@
>    rich,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "mlx-vlm";
> -  version = "0.3.9";

please mention this change in the PR title
