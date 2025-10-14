From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: cmake 4 patch
Date: Tue, 14 Oct 2025 00:53:35 +0000
Message-ID: <451827.rc2427643476@nixpkgs.nixlore.dev>
In-Reply-To: <451827.patch.ec562ee7949b@nixpkgs.nixlore.dev>
References: <451827@nixpkgs.nixlore.dev> <451827.patch.ec562ee7949b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451827#discussion_r2427643476
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
> @@ -23,6 +24,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # NOTE(netcrns):
> +    # i'm just pulling the patch from a relevant pr here,
> +    # hoping it'll get merged upstream sooner or later
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/Attnam/ivan/pull/676.patch";

This url is not stable, please vendor the patch instead
