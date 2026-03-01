From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyorc: unpin protobuf
Date: Sun, 01 Mar 2026 16:57:26 +0000
Message-ID: <493380.rc2869485388@nixpkgs.nixlore.dev>
In-Reply-To: <493380.rc2856071176@nixpkgs.nixlore.dev>
References: <493380@nixpkgs.nixlore.dev> <493380.rc2856071176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493380#discussion_r2869485388
X-GitHub-Login: mjoerg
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

Yes, that also works.
