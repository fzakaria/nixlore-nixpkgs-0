From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.atopile: fix build with pygls v2
Date: Tue, 06 Jan 2026 13:15:30 +0000
Message-ID: <477400.rc2664890460@nixpkgs.nixlore.dev>
In-Reply-To: <477400.rc2664414670@nixpkgs.nixlore.dev>
References: <477400@nixpkgs.nixlore.dev> <477400.rc2664414670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477400#discussion_r2664890460
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -75,6 +76,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-SB6D1738t3kQJI+V9ClVsByHm6BsLl078N/wDAHJE6E=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "migrate-to-pygls-v2.patch";
> +      url = "https://github.com/atopile/atopile/pull/1533.patch";

You should be referencing the merge commit: https://github.com/atopile/atopile/commit/1dabd5250a108ea42ab11f2ac124556a886935d2
