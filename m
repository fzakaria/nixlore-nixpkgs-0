From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Wed, 28 Jan 2026 18:47:32 +0000
Message-ID: <482691.rc2738031648@nixpkgs.nixlore.dev>
In-Reply-To: <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev> <482691.patch.ea904951aab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#discussion_r2738031648
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchPypi,
> +}:
> +buildPythonPackage rec {
> +  pname = "ufo-extractor";
> +  version = "0.8.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

You should use [fetchFromGithub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) instead.
