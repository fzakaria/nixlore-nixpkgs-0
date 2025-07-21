From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Mon, 21 Jul 2025 22:02:49 +0000
Message-ID: <427228.rc2220451600@nixpkgs.nixlore.dev>
In-Reply-To: <427228.rc2220435178@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.rc2220435178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2220451600
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  ...
> +}:
> +with pkgs;
> +python3Packages.buildPythonPackage rec {
> +  pname = "Simperium3";
> +  version = "0.1.5";
> +
> +  src = python3Packages.fetchPypi {

fetchPypi is what has worked
