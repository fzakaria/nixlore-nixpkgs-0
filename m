From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccid: fix installCheckPhase on darwin, use fetchFromGitHub
Date: Sun, 27 Jul 2025 02:13:36 +0000
Message-ID: <428170.rc2233596706@nixpkgs.nixlore.dev>
In-Reply-To: <428170.patch.744bb9139aab@nixpkgs.nixlore.dev>
References: <428170@nixpkgs.nixlore.dev> <428170.patch.744bb9139aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428170#discussion_r2233596706
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
> @@ -17,9 +17,11 @@ stdenv.mkDerivation rec {
>    pname = "ccid";
>    version = "1.6.2";
>  
> -  src = fetchurl {
> -    url = "https://ccid.apdu.fr/files/${pname}-${version}.tar.xz";
> -    hash = "sha256-QZWEEJUBV+Yi+dkcnnjHtwjbdOIvcRkMWB0k0gVk1Ek=";
> +  src = fetchFromGitHub {
> +    owner = "LudovicRousseau";

It is the same author: https://blog.apdu.fr/posts/2023/01/github-sponsor-2022-status/
