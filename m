From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 16:00:30 +0000
Message-ID: <445755.rc2376294867@nixpkgs.nixlore.dev>
In-Reply-To: <445755.patch.7db88df84f01@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev> <445755.patch.7db88df84f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#discussion_r2376294867
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuna-profiler/package.nix b/pkgs/by-name/tu/tuna-profiler/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  fetchurl,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
because `python3.pkgs` doesn't work when cross-compiling
