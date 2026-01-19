From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 19 Jan 2026 11:46:41 +0000
Message-ID: <479390.rc2704430974@nixpkgs.nixlore.dev>
In-Reply-To: <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2704430974
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";

We should only use version numbers when the source project does so. If you haven't already, please reach out to the project's authors to see if they would be willing to publish versioned releases. In the meantime, please use a date in ISO 8601 format to more clearly indicate that this is _not_ formally versioned.
