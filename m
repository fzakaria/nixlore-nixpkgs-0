From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtrlib: fix build with CMake 4
Date: Thu, 09 Oct 2025 14:08:22 +0000
Message-ID: <450064.rc2416934271@nixpkgs.nixlore.dev>
In-Reply-To: <450064.rc2416819982@nixpkgs.nixlore.dev>
References: <450064@nixpkgs.nixlore.dev> <450064.rc2416819982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450064#discussion_r2416934271
X-GitHub-Login: rhoriguchi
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

Thank you, no idea how this got in here. I probably tried to copy the name to search and didn't hold `CTRL`.
