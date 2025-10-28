From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 03:58:58 +0000
Message-ID: <456329.rc2467805389@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2467742040@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2467742040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2467805389
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +in
> +buildPythonPackage {
> +  pname = "bce-python-sdk";
> +  inherit version;
> +  disabled = pythonAtLeast "3.13";
> +  pyproject = true;
> +
> +  src = fetchPypi {

issue in https://github.com/baidubce/bce-sdk-python/issues/13
