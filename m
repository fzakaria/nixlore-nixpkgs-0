From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 08 Apr 2026 06:46:36 +0000
Message-ID: <506150.rc3049622018@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3049414612@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3049414612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3049622018
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,71 @@
> +{
> +  stdenvNoCC,
> +  fetchurl,
> +  lib,
> +  versionCheckHook,
> +  build_as_for_nixos ? true,

This flag can be set to false, so the build can skip the wrapping in buildFHSEnv for non-NixOS Linux distros, e.g., Ubuntu

https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3048378921
