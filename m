From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sloc: repackage using buildNpmPackage
Date: Sat, 29 Nov 2025 01:23:46 +0000
Message-ID: <466101.rc2572706722@nixpkgs.nixlore.dev>
In-Reply-To: <466101.patch.7de00d157b7f@nixpkgs.nixlore.dev>
References: <466101@nixpkgs.nixlore.dev> <466101.patch.7de00d157b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466101#discussion_r2572706722
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sloc/package.nix b/pkgs/by-name/sl/sloc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    '';
> +
> +  dontNpmBuild = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    npm run prepublish

can replace the buildPhase with `npmBuildScript = "prepublish";`. on mobile so cant do a suggestion, sorry
