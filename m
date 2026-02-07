From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lichess-external-engine: init at a6ef15a
Date: Sat, 07 Feb 2026 12:55:14 +0000
Message-ID: <487931.rc2777512671@nixpkgs.nixlore.dev>
In-Reply-To: <487931.patch.fad0bc95f066@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev> <487931.patch.fad0bc95f066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931#discussion_r2777512671
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3033,7 +3033,7 @@ with pkgs;
>  
>    licensee = callPackage ../tools/package-management/licensee { };
>  
> -  lichess-external-engine = python3Packages.callPackage ../by-name/li/lichess-external-engine/package.nix { };
> +  lichess-external-engine = callPackage ../by-name/li/lichess-external-engine/package.nix { };

This is no longer needed
