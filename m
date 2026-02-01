From: "GNUqb114514" <GNUqb114514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Sun, 01 Feb 2026 13:36:21 +0000
Message-ID: <482691.rc2751244983@nixpkgs.nixlore.dev>
In-Reply-To: <482691.rc2738031648@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev> <482691.rc2738031648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#discussion_r2751244983
X-GitHub-Login: GNUqb114514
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

Both [Official NixOS Wiki](https://wiki.nixos.org/wiki/Packaging/Python) and [Nixpkgs Reference Manual](https://nixos.org/manual/nixpkgs/stable/#python-library-packages-in-nixpkgs) seems to prefer `fetchPypi` over `fetchFromGithub`, but `grep` told me that the use of `fetchFromGitHub` is about 12000 times but `fetchPypi` is about 6000 times. Could you tell me the difference, please?
