From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OpenOrbitalOptimizer: 0.1.0 -> 0.2.0
Date: Wed, 24 Sep 2025 12:32:03 +0000
Message-ID: <445777.rc2375633090@nixpkgs.nixlore.dev>
In-Reply-To: <445777.patch.81951e6dd6b5@nixpkgs.nixlore.dev>
References: <445777@nixpkgs.nixlore.dev> <445777.patch.81951e6dd6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445777#discussion_r2375633090
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/integratorxx/package.nix b/pkgs/by-name/in/integratorxx/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  catch2_3,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "IntegratorXX";

```suggestion
  pname = "integratorxx";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
