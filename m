From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.concord232: init at 0.15
Date: Wed, 20 Aug 2025 02:10:56 +0000
Message-ID: <434626.rc2286810515@nixpkgs.nixlore.dev>
In-Reply-To: <434626.patch.d32278bffa25@nixpkgs.nixlore.dev>
References: <434626@nixpkgs.nixlore.dev> <434626.patch.d32278bffa25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434626#discussion_r2286810515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/concord232/default.nix b/pkgs/development/python-modules/concord232/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "concord232";
> +  version = "0.15";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

Shouldn't we use `fetchPypi`?
https://github.com/JasonCarter80/concord232/issues/22
