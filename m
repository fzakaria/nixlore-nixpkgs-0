From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.11.2 -> 18.12.2
Date: Sun, 18 Oct 2026 13:33:12 +0000
Message-ID: <575401.rc4307217070@nixpkgs.nixlore.dev>
In-Reply-To: <575401.rc4305953956@nixpkgs.nixlore.dev>
References: <575401@nixpkgs.nixlore.dev> <575401.rc4305953956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575401#discussion_r4307217070
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -32,7 +32,7 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "omp";
> -  version = "18.11.2";
> +  version = "18.12.0";

Yeah, it's somewhat futile to think we'll always have the latest option in tree.
