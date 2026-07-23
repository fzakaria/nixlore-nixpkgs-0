From: "vherrmann" <vherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzhuyin: init at 0.0.3
Date: Thu, 23 Jul 2026 17:08:38 +0000
Message-ID: <520203.rc3639981445@nixpkgs.nixlore.dev>
In-Reply-To: <520203.rc3637686683@nixpkgs.nixlore.dev>
References: <520203@nixpkgs.nixlore.dev> <520203.rc3637686683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520203#discussion_r3639981445
X-GitHub-Login: vherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzhuyin/default.nix b/pkgs/development/python-modules/pyzhuyin/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pyzhuyin";
> +  version = "0.0.3";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

fixed
