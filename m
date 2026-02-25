From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyorc: unpin protobuf
Date: Wed, 25 Feb 2026 23:49:36 +0000
Message-ID: <493380.rc2856071176@nixpkgs.nixlore.dev>
In-Reply-To: <493380.patch.f96261f8abd1@nixpkgs.nixlore.dev>
References: <493380@nixpkgs.nixlore.dev> <493380.patch.f96261f8abd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493380#discussion_r2856071176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>  
>    buildInputs = [
>      pkgs.lz4
> -    pkgs.protobuf_31
> +    pkgs.protobuf_33

Can't we simply unpin it now?
