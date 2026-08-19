From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Wed, 19 Aug 2026 22:21:44 +0000
Message-ID: <528117.rc3817147568@nixpkgs.nixlore.dev>
In-Reply-To: <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3817147568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  inherit pname version src;
> +
> +  __structuredAttrs = true;
> +
> +  postPatch = ''
> +    cp ${patchedPackageJSON} package.json
> +    # Upstream source does not include a package-lock.json, so it was regenerated

Please open a ticket with upstream to commit that file.
