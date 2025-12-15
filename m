From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:13:52 +0000
Message-ID: <470777.rc2620868361@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.390ae425c0fd@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.390ae425c0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620868361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tracing/default.nix b/pkgs/development/python-modules/tracing/default.nix
> @@ -11,8 +11,8 @@ buildPythonPackage rec {
>    format = "setuptools";
>  
>    src = fetchurl {
> -    url = "http://code.liw.fi/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";
> -    sha256 = "1l4ybj5rvrrcxf8csyq7qx52izybd502pmx70zxp46gxqm60d2l0";
> +    url = "https://debian.mcc.ac.uk/debian/pool/main/p/python-tracing/python-tracing_${version}.orig.tar.gz";

Please use the primary debian mirror
