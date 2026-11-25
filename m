From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Wed, 25 Nov 2026 19:23:06 +0000
Message-ID: <582912.rc4699782242@nixpkgs.nixlore.dev>
In-Reply-To: <582912.rc4567433933@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev> <582912.rc4567433933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912#discussion_r4699782242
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

No: the stubs are generated per Lean build and only published to PyPI. The generator repository has no tags, no releases and no generated output to fetch.
