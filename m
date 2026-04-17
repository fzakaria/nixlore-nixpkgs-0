From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 17 Apr 2026 20:18:08 +0000
Message-ID: <506150.rc3103036201@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3102700745@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3102700745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3103036201
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  stdenvNoCC,
> +  fetchurl,
> +  lib,
> +  versionCheckHook,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mpm";

Isn't it supposed to be equal to the upstream package name according to the guidelines? The upstream name is "mpm"
