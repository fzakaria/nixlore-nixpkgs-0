From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Tue, 16 Jun 2026 09:28:44 +0000
Message-ID: <528779.rc3419573728@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.c67d9af39c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3419573728
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  seaborn,
> +  statsmodels,
> +  tabulate,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "pingouin";
> +  version = "0.6.1";
> +  format = "pyproject";

Usually people use nowadays `pyproject = true;`. See https://github.com/nix-community/nix-init .
