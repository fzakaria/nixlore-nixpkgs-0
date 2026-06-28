From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Sun, 28 Jun 2026 19:38:38 +0000
Message-ID: <442838.rc3488429388@nixpkgs.nixlore.dev>
In-Reply-To: <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3488429388
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -67,6 +71,8 @@ stdenv.mkDerivation rec {
>  
>    dontCheckForBrokenSymlinks = true;
>  
> +  pnpmInstallFlags = [ "--shamefully-hoist" ];

I'm curious why was this added, the package builds and runs for me without this flag.
