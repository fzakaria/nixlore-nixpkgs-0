From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlucas: init at 21.0.2
Date: Mon, 09 Mar 2026 23:08:46 +0000
Message-ID: <491178.rc2908398558@nixpkgs.nixlore.dev>
In-Reply-To: <491178.patch.2e795a603c58@nixpkgs.nixlore.dev>
References: <491178@nixpkgs.nixlore.dev> <491178.patch.2e795a603c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491178#discussion_r2908398558
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlucas/package.nix b/pkgs/by-name/ml/mlucas/package.nix
> @@ -0,0 +1,76 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +  gmp,

```suggestion
  lib,
  stdenv,
  fetchFromGitHub,
```
Nit: usually, we always put `lib` and `stdenv` first.
