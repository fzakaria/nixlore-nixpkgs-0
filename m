From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsis-svd: 0.4-unstable-2024-01-25 -> 0.6
Date: Thu, 25 Sep 2025 10:10:18 +0000
Message-ID: <444775.rc2378537680@nixpkgs.nixlore.dev>
In-Reply-To: <444775.patch.f46ba86dbd50@nixpkgs.nixlore.dev>
References: <444775@nixpkgs.nixlore.dev> <444775.patch.f46ba86dbd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444775#discussion_r2378537680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
> @@ -38,6 +38,7 @@ buildPythonPackage {
>    meta = {
>      description = "CMSIS SVD parser";
>      homepage = "https://github.com/cmsis-svd/cmsis-svd";
> +    changelog = "https://github.com/cmsis-svd/cmsis-svd/blob/${src.rev}/CHANGELOG";

should this be `src.tag`?
