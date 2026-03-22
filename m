From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendspin-cli: init at 5.3.0
Date: Sun, 22 Mar 2026 21:52:06 +0000
Message-ID: <498236.rc2972146082@nixpkgs.nixlore.dev>
In-Reply-To: <498236.patch.ea64d6ff3d6c@nixpkgs.nixlore.dev>
References: <498236@nixpkgs.nixlore.dev> <498236.patch.ea64d6ff3d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498236#discussion_r2972146082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris-api/default.nix b/pkgs/development/python-modules/mpris-api/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "mpris-api";
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

We want to fetch from bitbucket and run tests
