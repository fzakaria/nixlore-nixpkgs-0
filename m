From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quantconnect-stubs: init at 18228
Date: Wed, 04 Nov 2026 15:52:28 +0000
Message-ID: <582903.rc4469823785@nixpkgs.nixlore.dev>
In-Reply-To: <582903.rc4468506131@nixpkgs.nixlore.dev>
References: <582903@nixpkgs.nixlore.dev> <582903.rc4468506131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582903#discussion_r4469823785
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantconnect-stubs/default.nix b/pkgs/development/python-modules/quantconnect-stubs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "quantconnect-stubs";
> +  version = "18228";
> +  pyproject = true;
> +
> +  src = fetchPypi {

There is no GitHub source for these: the stubs are generated per Lean build and only published to PyPI. `quantconnect-stubs-generator` has no tags or releases and the generated files are not in that repository.
