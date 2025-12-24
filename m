From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mstflint: 4.34.0-1 -> 4.34.1-2
Date: Wed, 24 Dec 2025 13:17:23 +0000
Message-ID: <473551.rc2645678457@nixpkgs.nixlore.dev>
In-Reply-To: <473551.patch.ca0118fe7a1e@nixpkgs.nixlore.dev>
References: <473551@nixpkgs.nixlore.dev> <473551.patch.ca0118fe7a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473551#discussion_r2645678457
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
> @@ -27,12 +27,11 @@
>  stdenv.mkDerivation rec {
>    pname = "mstflint";
>  
> -  # if you update the version of this package, also update the input hash in mstflint_access!
> -  version = "4.34.0-1";
> +  version = "4.34.1-2";
>  
>    src = fetchurl {

This should use `fetchFromGitHub` now that it only fetches the "normal" sources.
