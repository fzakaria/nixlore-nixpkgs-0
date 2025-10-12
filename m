From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 16:14:54 +0000
Message-ID: <451098.rc2424488087@nixpkgs.nixlore.dev>
In-Reply-To: <451098.rc2423409833@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.rc2423409833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2424488087
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
> @@ -1,55 +1,87 @@
> [...]
> +  cmakeFlags = [
> +    "-DWARNINGS=ON"
> +    "-DWERROR=ON"
> +    "-DBUILD_EXTRA=OFF"
> +    "-DBUILD_TESTS=OFF"
> +  ];
> 
>    meta = {

I'm not sure about that. The GitHub repos refer to the github.io page.
