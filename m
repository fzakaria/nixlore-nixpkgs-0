From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csmith: modernize package derivations
Date: Wed, 18 Feb 2026 22:20:40 +0000
Message-ID: <490816.rc2824735759@nixpkgs.nixlore.dev>
In-Reply-To: <490816.patch.8a46bb94958b@nixpkgs.nixlore.dev>
References: <490816@nixpkgs.nixlore.dev> <490816.patch.8a46bb94958b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490816#discussion_r2824735759
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csmith/package.nix b/pkgs/by-name/cs/csmith/package.nix
> @@ -8,15 +8,19 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "csmith";
>    version = "2.3.0";
>  
>    src = fetchurl {

Please use fetchFromGithub
