From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: 0.9.0 -> 0.9.2
Date: Thu, 27 Aug 2026 04:19:35 +0000
Message-ID: <556668.rc3868684389@nixpkgs.nixlore.dev>
In-Reply-To: <556668.patch.a33e99f87c25@nixpkgs.nixlore.dev>
References: <556668@nixpkgs.nixlore.dev> <556668.patch.a33e99f87c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556668#discussion_r3868684389
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
> @@ -44,7 +44,7 @@ buildNpmPackage (finalAttrs: {
>    buildInputs = [ udev ];
>  
>    env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> -  npmDepsHash = "sha256-DLkI9a030uM2X1et94e4nd/HEyw5ugtK8NEAn/J8p9U=";
> +  npmDepsHash = "sha256-38hDI0z3lrdSvMTUZAotIuT7Kt/NZcl8UdrYpum1i1M=";
>    makeCacheWritable = true;
>  
>    guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };

diff looks good, but could you extend this bit hy setting { winboat = finalAttrs.finalPackage; } been meaning to add this with my PR pre release. I will test it later today
