From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sat, 01 Nov 2025 06:33:52 +0000
Message-ID: <457402.rc2483155126@nixpkgs.nixlore.dev>
In-Reply-To: <457402.patch.cf67993b3e17@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.patch.cf67993b3e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2483155126
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/partftpy/default.nix b/pkgs/development/python-modules/partftpy/default.nix
> @@ -0,0 +1,31 @@
> +# mostly copied from https://github.com/9001/copyparty/blob/hovudstraum/contrib/package/nix/partftpy/default.nix
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchurl,
> +  setuptools,
> +}:
> +buildPythonPackage rec {

separate packages must be submitted in separate commits, and strictly in the order of dependency
