From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: run pytest unit tests
Date: Tue, 20 Jan 2026 05:07:47 +0000
Message-ID: <475943.rc2706775823@nixpkgs.nixlore.dev>
In-Reply-To: <475943.patch.a361eddce2f5@nixpkgs.nixlore.dev>
References: <475943@nixpkgs.nixlore.dev> <475943.patch.a361eddce2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475943#discussion_r2706775823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "aliyun-python-sdk-alimt";
> +  version = "3.2.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {

Can we ask upstream to tag releases?
