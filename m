From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: use the release tarball instead of pandoc
Date: Tue, 03 Nov 2026 19:25:34 +0000
Message-ID: <582669.rc4459443185@nixpkgs.nixlore.dev>
In-Reply-To: <582669.rc4455629913@nixpkgs.nixlore.dev>
References: <582669@nixpkgs.nixlore.dev> <582669.rc4455629913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582669#discussion_r4459443185
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
> @@ -19,11 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    version = "65.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "linux-rdma";
> -    repo = "rdma-core";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-cAaWVE6/JU8ezjx+XrxNI6Su6VKxb2Jxl29sxU/yepI=";
> +  src = fetchurl {

Added, with the typos fixed.
