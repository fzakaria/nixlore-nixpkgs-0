From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sat, 11 Apr 2026 14:47:13 +0000
Message-ID: <505852.rc3068168872@nixpkgs.nixlore.dev>
In-Reply-To: <505852.rc3035754762@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.rc3035754762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3068168872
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

Sorry can you explain what you mean? The `blender` package still points at a file called `.blender-wrapped`. There's no blender-unwrapped package as far as I can see
