From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 16 Jun 2026 01:14:39 +0000
Message-ID: <527809.rc3417535393@nixpkgs.nixlore.dev>
In-Reply-To: <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3417535393
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -6,32 +6,31 @@
> [...]
> +  version = "18.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "johannesjo";
>      repo = "super-productivity";
>      tag = "v${version}";
> -    hash = "sha256-LPLbHmUsFS0iw0iUfWrc4fXJ+/R33ne7aWcPKEtgtyc=";
> -

Now that there is no longer an extra derivation, wouldn't it make sense to move version and src back inside buildNpmPackage?
