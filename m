From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: 0.0.7 -> 0.0.10
Date: Sat, 18 Apr 2026 22:11:33 +0000
Message-ID: <488506.rc3105916336@nixpkgs.nixlore.dev>
In-Reply-To: <488506.rc2779953688@nixpkgs.nixlore.dev>
References: <488506@nixpkgs.nixlore.dev> <488506.rc2779953688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488506#discussion_r3105916336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
> @@ -28,7 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> -  doCheck = lib.versionAtLeast finalAttrs.version "0.0.8";
> +  # Needs https://github.com/zed-industries/package-version-server/pull/2 to be merged
> +  doCheck = lib.versionAtLeast finalAttrs.version "0.0.11";

We do not want to collect dead code in nixpkgs and that is dead code.
