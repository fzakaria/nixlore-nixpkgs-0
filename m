From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rmlint: fix build
Date: Sat, 24 Oct 2026 03:20:25 +0000
Message-ID: <577125.rc4365820826@nixpkgs.nixlore.dev>
In-Reply-To: <577125.patch.4ba60e990ce2@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev> <577125.patch.4ba60e990ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125#discussion_r4365820826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      pkg-config
> -    python3.pkgs.sphinx
> +    buildPackages.python3.pkgs.sphinx

Would be using python3Packages also work here?
