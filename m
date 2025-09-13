From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 13 Sep 2025 19:02:13 +0000
Message-ID: <442704.rc2346899761@nixpkgs.nixlore.dev>
In-Reply-To: <442704.patch.7800d1108883@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev> <442704.patch.7800d1108883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#discussion_r2346899761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +crystal_1_17.buildCrystalPackage rec {
> +  pname = "coverage-reporter";
> +  version = "0.6.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "coverallsapp";
> +    repo = "coverage-reporter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
