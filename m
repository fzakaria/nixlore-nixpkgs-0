From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: init at 0.4.1b1
Date: Sat, 21 Feb 2026 18:16:10 +0000
Message-ID: <492333.rc2836427802@nixpkgs.nixlore.dev>
In-Reply-To: <492333.rc2835998885@nixpkgs.nixlore.dev>
References: <492333@nixpkgs.nixlore.dev> <492333.rc2835998885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492333#discussion_r2836427802
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # dependencies
> +  pydantic,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "onepassword-sdk";
> +  version = "0.4.1b1";
> +  format = "setuptools";

It won't work with that. They are using `setup.py`, no `pyproject.toml`.
