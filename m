From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uwotm8: init at 0.1.6
Date: Tue, 13 Jan 2026 16:52:11 +0000
Message-ID: <479656.rc2687257959@nixpkgs.nixlore.dev>
In-Reply-To: <479656.patch.d2555f55631f@nixpkgs.nixlore.dev>
References: <479656@nixpkgs.nixlore.dev> <479656.patch.d2555f55631f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479656#discussion_r2687257959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/breame/default.nix b/pkgs/development/python-modules/breame/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "breame";
> +  version = "0.1.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

`fetchFromGitHub` is preferred
