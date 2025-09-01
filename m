From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Mon, 01 Sep 2025 23:28:50 +0000
Message-ID: <436468.rc2314654837@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2314654837
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

See https://github.com/NixOS/nixpkgs/issues/310373. I don't agree really agree with the argument, though.
