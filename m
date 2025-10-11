From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastools: fix compilation with cmake4
Date: Sat, 11 Oct 2025 18:27:46 +0000
Message-ID: <451082.rc2423079905@nixpkgs.nixlore.dev>
In-Reply-To: <451082.patch.171d27058829@nixpkgs.nixlore.dev>
References: <451082@nixpkgs.nixlore.dev> <451082.patch.171d27058829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451082#discussion_r2423079905
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./drop-64-suffix.patch # necessary to prevent '64' from being appended to the names of the executables
> +    # https://github.com/lastools/LAStools/pull/234
> +    ./cmake.diff

This pull request has been merged 7 month ago, you can directly fetch it from its stable link and using `fetchpatch`
