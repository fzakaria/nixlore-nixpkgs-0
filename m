From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Fri, 10 Apr 2026 18:59:34 +0000
Message-ID: <505852.rc3066216572@nixpkgs.nixlore.dev>
In-Reply-To: <505852.rc3035754762@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.rc3035754762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3066216572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
> @@ -5,7 +5,7 @@
>    extraModules ? [ ],
>  }:
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = blender.pname + "-wrapped";

Than the unwrapped package should be named blender-unwrapped?
