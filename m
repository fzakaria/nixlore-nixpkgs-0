From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wb32-dfu-updater: fix broken CMake 4 build
Date: Tue, 07 Oct 2025 19:21:20 +0000
Message-ID: <449615.rc2411657251@nixpkgs.nixlore.dev>
In-Reply-To: <449615.patch.d32084bf5ccb@nixpkgs.nixlore.dev>
References: <449615@nixpkgs.nixlore.dev> <449615.patch.d32084bf5ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449615#discussion_r2411657251
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wb/wb32-dfu-updater/package.nix b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
>    };
>  
> +  patches = [ ./patches/fix-cmake4-build.patch ];

A comment pointing to the upstream PR would be nice. And you don't need to put patches in a dedicated directory, there already is the package directory so it is reasonably clean.
