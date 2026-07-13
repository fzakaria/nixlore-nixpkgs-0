From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: fix build on Python 3.14
Date: Mon, 13 Jul 2026 15:32:03 +0000
Message-ID: <541487.rc3571943610@nixpkgs.nixlore.dev>
In-Reply-To: <541487.patch.ff3d8044cf03@nixpkgs.nixlore.dev>
References: <541487@nixpkgs.nixlore.dev> <541487.patch.ff3d8044cf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541487#discussion_r3571943610
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
> @@ -17,6 +18,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-4crTuqynQt8Nyjqea6DpREtLy7ydRF0hNVnc7tUnO1k=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {

Usually we add a comment explaining the purpose of the patch, but also mention whether it must be removed at the next bump and stuff like that. While the name of patch is meaningful, I would add more details for the next reviewers/maintainers.
