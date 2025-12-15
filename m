From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Mon, 15 Dec 2025 10:56:24 +0000
Message-ID: <470163.rc2618934005@nixpkgs.nixlore.dev>
In-Reply-To: <470163.rc2618380707@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev> <470163.rc2618380707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2618934005
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/python-ciel/package.nix b/pkgs/by-name/py/python-ciel/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  python3Packages,
> +}:
> +
> +let
> +  buildPythonApplication = python3Packages.buildPythonApplication;
> +in
> +
> +buildPythonApplication rec {

Done.
