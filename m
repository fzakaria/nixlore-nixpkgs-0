From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: modernize, add self as maintainer
Date: Sun, 23 Nov 2025 01:36:35 +0000
Message-ID: <458321.rc2553684842@nixpkgs.nixlore.dev>
In-Reply-To: <458321.patch.1d2029b4c344@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev> <458321.patch.1d2029b4c344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321#discussion_r2553684842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subunit/package.nix b/pkgs/by-name/su/subunit/package.nix
> @@ -9,37 +9,43 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "subunit";
>    version = "1.4.2";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/subunit/trunk/${version}/+download/${pname}-${version}.tar.gz";
> +    url = "https://launchpad.net/subunit/trunk/${finalAttrs.version}/+download/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

same here
