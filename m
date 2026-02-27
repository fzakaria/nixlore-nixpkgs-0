From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Fri, 27 Feb 2026 23:51:10 +0000
Message-ID: <491148.rc2866666887@nixpkgs.nixlore.dev>
In-Reply-To: <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2866666887
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "llr";
> +  version = "4.0.7b3";
> +
> +  src = fetchzip {
> +    url = "http://jpenne.free.fr/llr4/llr${
> +      builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
> +    }src.zip";

The release tarball is 120MB with a dozen of binary blobs, do they have like, a proper source tarball without all these?
