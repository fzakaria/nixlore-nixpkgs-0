From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Fri, 12 Dec 2025 16:43:02 +0000
Message-ID: <470163.rc2614901924@nixpkgs.nixlore.dev>
In-Reply-To: <470163.r3572715130@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.r3572715130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2614901924
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/python-ciel/package.nix b/pkgs/by-name/py/python-ciel/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +let
> +  buildPythonApplication = python3Packages.buildPythonApplication;
> +in
> +

This is not needed once package is called from `pkgs/top-level/python-packages.nix``
