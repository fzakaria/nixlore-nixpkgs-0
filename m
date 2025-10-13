From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcomicbook: fix build issue with CMake 4
Date: Mon, 13 Oct 2025 05:20:16 +0000
Message-ID: <451544.rc2425238558@nixpkgs.nixlore.dev>
In-Reply-To: <451544.patch.5265b295f489@nixpkgs.nixlore.dev>
References: <451544@nixpkgs.nixlore.dev> <451544.patch.5265b295f489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451544#discussion_r2425238558
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qc/qcomicbook/package.nix b/pkgs/by-name/qc/qcomicbook/package.nix
> @@ -18,6 +19,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1b769lp6gfwds4jb2g7ymhdm9c06zg57zpyz3zpdb40w07zfsjzv";
>    };
>  
> +  patches = [
> +    # cmake-4 compatibility
> +    (fetchpatch {
> +      name = "cmake-4.patch";

```suggestion
    # https://github.com/stolowski/QComicBook/pull/45
    (fetchpatch {
      name = "cmake-4-compatibility.patch";
```
