From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Fri, 20 Feb 2026 05:55:14 +0000
Message-ID: <489592.rc2831515849@nixpkgs.nixlore.dev>
In-Reply-To: <489592.rc2831481453@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.rc2831481453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2831515849
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -26,40 +22,35 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "opensfm";
> -  version = "unstable-2023-12-09";
> +  version = "0.5.1-unstable-2026-02-11";
>    pyproject = true;
>  
> +  __structuredAttrs = true;

Initially for finding errors, right now for prevention of introducing new, there is ongoing effort for __structuredAttrsByDefault
