From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: fix build on Python 3.14
Date: Mon, 13 Jul 2026 15:42:21 +0000
Message-ID: <541487.rc3572016101@nixpkgs.nixlore.dev>
In-Reply-To: <541487.rc3571943610@nixpkgs.nixlore.dev>
References: <541487@nixpkgs.nixlore.dev> <541487.rc3571943610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541487#discussion_r3572016101
X-GitHub-Login: geri1701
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

Done, thanks! Added a comment explaining why the patch is needed and that it should be removed with the next release.
