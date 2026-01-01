From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intel-compute-runtime-legacy1:_24.35.30872.32_?= =?utf-8?q?=E2=86=92_24.35.30872.41?=
Date: Thu, 01 Jan 2026 02:58:04 +0000
Message-ID: <475636.rc2656055288@nixpkgs.nixlore.dev>
In-Reply-To: <475636.patch.53c995ea8b95@nixpkgs.nixlore.dev>
References: <475636@nixpkgs.nixlore.dev> <475636.patch.53c995ea8b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475636#discussion_r2656055288
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
> @@ -38,6 +39,13 @@ stdenv.mkDerivation rec {
>      level-zero
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/intel/compute-runtime/commit/38fdd9d36c5e8a471f38d3f131c2fdf6720e2577.patch";

Please vendor this patch and comment with PR link

https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
