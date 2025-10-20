From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc_tools, minc_widgets: CMake 4 compatibility
Date: Mon, 20 Oct 2025 03:30:50 +0000
Message-ID: <453566.rc2443742253@nixpkgs.nixlore.dev>
In-Reply-To: <453566.rc2443558699@nixpkgs.nixlore.dev>
References: <453566@nixpkgs.nixlore.dev> <453566.rc2443558699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453566#discussion_r2443742253
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minc_widgets/package.nix b/pkgs/by-name/mi/minc_widgets/package.nix
> @@ -22,6 +23,14 @@ stdenv.mkDerivation {
>      sha256 = "1b9g6lf37wpp211ikaji4rf74rl9xcmrlyqcw1zq3z12ji9y33bm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "cmake-fix";

Done.
