From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sat, 04 Apr 2026 16:21:25 +0000
Message-ID: <505852.rc3035754762@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.6b78cffb61e8@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.6b78cffb61e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3035754762
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
> @@ -5,7 +5,7 @@
>    extraModules ? [ ],
>  }:
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = blender.pname + "-wrapped";

FYI @amarshall @veprbl - changed this as it was causing `blender` to get named `blender-wrapped` when using `blender.withPackages` which is unexpected when scripting
