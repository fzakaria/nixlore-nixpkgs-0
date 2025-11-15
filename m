From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Sat, 15 Nov 2025 00:17:02 +0000
Message-ID: <461728.rc2529304606@nixpkgs.nixlore.dev>
In-Reply-To: <461728.rc2529274245@nixpkgs.nixlore.dev>
References: <461728@nixpkgs.nixlore.dev> <461728.rc2529274245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461728#discussion_r2529304606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
> @@ -36,13 +35,16 @@ stdenv.mkDerivation rec {
>      substituteInPlace nsd-control-setup.sh.in --replace openssl ${openssl}/bin/openssl
>    '';
>  
> +  nativeBuildInputs = [
> +    pkg-config

It probably makes no real world difference but we can add it back
