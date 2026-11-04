From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quantconnect-stubs: init at 18228
Date: Wed, 04 Nov 2026 14:05:09 +0000
Message-ID: <582903.rc4468506131@nixpkgs.nixlore.dev>
In-Reply-To: <582903.patch.d227af1165ee@nixpkgs.nixlore.dev>
References: <582903@nixpkgs.nixlore.dev> <582903.patch.d227af1165ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582903#discussion_r4468506131
X-GitHub-Login: SuperSandro2000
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

fetch from github
