From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtrlib: fix build with CMake 4
Date: Thu, 09 Oct 2025 13:33:56 +0000
Message-ID: <450064.rc2416819982@nixpkgs.nixlore.dev>
In-Reply-To: <450064.patch.2dca904c1d47@nixpkgs.nixlore.dev>
References: <450064@nixpkgs.nixlore.dev> <450064.patch.2dca904c1d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450064#discussion_r2416819982
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtrlib/package.nix b/pkgs/by-name/rt/rtrlib/package.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>    version = "0.8.0";
>  
>    src = fetchFromGitHub {
> -    repo = "rtrlib";
> +    repo = "rtrlibc";

Why change the repo to `rtrlibc`? There is no repository named `rtrlib/rtrlibc` on GitHub.
