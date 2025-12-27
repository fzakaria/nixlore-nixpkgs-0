From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.groupie: init at 0.2.1
Date: Sat, 27 Dec 2025 03:03:24 +0000
Message-ID: <474368.rc2648829971@nixpkgs.nixlore.dev>
In-Reply-To: <474368.rc2648407271@nixpkgs.nixlore.dev>
References: <474368@nixpkgs.nixlore.dev> <474368.rc2648407271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474368#discussion_r2648829971
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groupie/default.nix b/pkgs/development/python-modules/groupie/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "groupie";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.13";
> +
> +  src = fetchPypi {

Done!
