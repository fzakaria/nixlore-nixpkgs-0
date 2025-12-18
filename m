From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] faust2: 2.81.10 -> 2.83.1, unpin LLVM
Date: Thu, 18 Dec 2025 09:08:28 +0000
Message-ID: <471911.rc2630200026@nixpkgs.nixlore.dev>
In-Reply-To: <471911.patch.96a25d754985@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev> <471911.patch.96a25d754985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911#discussion_r2630200026
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
> @@ -36,6 +37,13 @@ stdenv.mkDerivation {
>      sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Could you add a comment describing what this patch does?
