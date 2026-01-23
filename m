From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: 3.3.1 -> 3.3.2
Date: Fri, 23 Jan 2026 10:26:01 +0000
Message-ID: <482880.rc2720625245@nixpkgs.nixlore.dev>
In-Reply-To: <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
References: <482880@nixpkgs.nixlore.dev> <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482880#discussion_r2720625245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
> @@ -56,8 +56,15 @@ stdenv.mkDerivation rec {
>      owner = "wargus";
>      repo = "wargus";
>      rev = "v${version}";
> -    sha256 = "sha256-yJeMFxCD0ikwVPQApf+IBuMQ6eOjn1fVKNmqh6r760c=";
> +    sha256 = "sha256-rU2uMhk7Hx9hrLR/iH2tHkJ2z4cVmJB3ISlvY6dfQKU=";
>    };
> +  patches = [
> +    (fetchurl {

Fetchpatch must be used to guarantee the stability of the patch file.
