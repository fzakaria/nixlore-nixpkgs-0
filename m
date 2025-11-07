From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connectome-workbench: 2.0.1 -> 2.1.0
Date: Fri, 07 Nov 2025 18:21:29 +0000
Message-ID: <457957.rc2504903348@nixpkgs.nixlore.dev>
In-Reply-To: <457957.patch.f0a15b8c4e5d@nixpkgs.nixlore.dev>
References: <457957@nixpkgs.nixlore.dev> <457957.patch.f0a15b8c4e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457957#discussion_r2504903348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/connectome-workbench/package.nix b/pkgs/by-name/co/connectome-workbench/package.nix
> @@ -6,57 +6,57 @@
> [...]
> +    hash = "sha256-f1T0i4x7rr3u/3ZvJ4cEAb377e7YcaGMKa2uUslVqR0=";
>    };
>  
>    sourceRoot = "${finalAttrs.src.name}/src";
>  
> -  patches = [
> -    # remove after next release:
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
