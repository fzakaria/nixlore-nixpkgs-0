From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Sun, 14 Jun 2026 04:21:05 +0000
Message-ID: <528117.rc3409006599@nixpkgs.nixlore.dev>
In-Reply-To: <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3409006599
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  npmDepsHash = "sha256-GQmVIkKYlsRXZLS4WLk47hmn87tmIu+AwShkzkK0Ih8=";
> +
> +  dontNpmBuild = true;
> +
> +  dontNpmPrune = true;
> +
> +  passthru.tests = {
> +    version = testers.testVersion {

One other optional thing: I believe [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) is the preferred modern test for this :)
