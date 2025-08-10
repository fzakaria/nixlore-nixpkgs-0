From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Sun, 10 Aug 2025 09:53:11 +0000
Message-ID: <432474.rc2265208683@nixpkgs.nixlore.dev>
In-Reply-To: <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r2265208683
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holesail/package.nix b/pkgs/by-name/ho/holesail/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +buildNpmPackage rec {

Nit: Use `finalAttrs` is [a good practice](https://github.com/NixOS/nixpkgs/issues/315337) as it's override friendly
