From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sloc: repackage using buildNpmPackage
Date: Sat, 29 Nov 2025 19:31:38 +0000
Message-ID: <466101.rc2573154646@nixpkgs.nixlore.dev>
In-Reply-To: <466101.rc2572706722@nixpkgs.nixlore.dev>
References: <466101@nixpkgs.nixlore.dev> <466101.rc2572706722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466101#discussion_r2573154646
X-GitHub-Login: tomodachi94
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

TIL, thank you 💖 🚀
