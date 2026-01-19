From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aristotle: init at 2.1.0
Date: Mon, 19 Jan 2026 12:50:31 +0000
Message-ID: <479492.rc2704652683@nixpkgs.nixlore.dev>
In-Reply-To: <479492.patch.527541eae0f1@nixpkgs.nixlore.dev>
References: <479492@nixpkgs.nixlore.dev> <479492.patch.527541eae0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479492#discussion_r2704652683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aristotlelib/default.nix b/pkgs/development/python-modules/aristotlelib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aristotlelib";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Can we fetch from the real source? Maybe those contain the tests, too?
