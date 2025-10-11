From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 11 Oct 2025 21:36:58 +0000
Message-ID: <442704.rc2423143364@nixpkgs.nixlore.dev>
In-Reply-To: <442704.rc2423141489@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev> <442704.rc2423141489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#discussion_r2423143364
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +crystal_1_17.buildCrystalPackage rec {
> +  pname = "coverage-reporter";
> +  version = "0.6.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "coverallsapp";
> +    repo = "coverage-reporter";
> +    rev = "v${version}";

ugh i think i had an old version cloned locally and my force push messed it up, will fix rn
