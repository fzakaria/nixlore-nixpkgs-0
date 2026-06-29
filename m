From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Mon, 29 Jun 2026 20:23:58 +0000
Message-ID: <442838.rc3494498314@nixpkgs.nixlore.dev>
In-Reply-To: <442838.rc3488429388@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.rc3488429388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3494498314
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

Thanks for the explanation and putting a comment about it in the code.
