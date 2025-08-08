From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-compute-runtime: 25.22.33944.8 -> 25.27.34303.6
Date: Fri, 08 Aug 2025 05:54:00 +0000
Message-ID: <431200.rc2262000762@nixpkgs.nixlore.dev>
In-Reply-To: <431200.patch.83cbd824a141@nixpkgs.nixlore.dev>
References: <431200@nixpkgs.nixlore.dev> <431200.patch.83cbd824a141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431200#discussion_r2262000762
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "intel-compute-runtime";
> -  version = "25.22.33944.8";
> +  version = "25.27.34303.6";

Their "Releases" page points to "25.27.34303.5" however I do see:

https://github.com/intel/compute-runtime/tree/25.27.34303.6
and even `25.27.34303.9`:
https://github.com/intel/compute-runtime/tree/25.27.34303.9

I don't mind keeping it `25.27.34303.6` or updating it to `25.27.34303.9`. Just wanted to point out ;)
