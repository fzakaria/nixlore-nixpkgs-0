From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-compute-runtime: 25.22.33944.8 -> 25.27.34303.6
Date: Fri, 08 Aug 2025 06:52:50 +0000
Message-ID: <431200.rc2262093297@nixpkgs.nixlore.dev>
In-Reply-To: <431200.rc2262000762@nixpkgs.nixlore.dev>
References: <431200@nixpkgs.nixlore.dev> <431200.rc2262000762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431200#discussion_r2262093297
X-GitHub-Login: SuperSandro2000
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

We only want the latest release. There are usually pre releases or other tags which are ignored.
