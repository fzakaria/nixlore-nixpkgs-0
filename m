From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Tue, 14 Oct 2025 07:17:59 +0000
Message-ID: <451542.rc2428151285@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2426755908@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2426755908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2428151285
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustc,
> +  perl,
> +}:
> +buildPythonPackage rec {
> +  pname = "impit";
> +  version = "0.7.1";
> +  format = "pyproject";
> +  src = fetchPypi {

Haven't managed to make it work yet, getting an issue with the Cargo.toml path.
