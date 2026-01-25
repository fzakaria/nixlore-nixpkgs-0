From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aristotle: init at 2.1.0
Date: Sun, 25 Jan 2026 23:23:15 +0000
Message-ID: <479492.rc2726014411@nixpkgs.nixlore.dev>
In-Reply-To: <479492.rc2704652683@nixpkgs.nixlore.dev>
References: <479492@nixpkgs.nixlore.dev> <479492.rc2704652683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479492#discussion_r2726014411
X-GitHub-Login: t4ccer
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

I actually don't think so. At least they don't advertise the repository anywhere and the license itself is unfree
