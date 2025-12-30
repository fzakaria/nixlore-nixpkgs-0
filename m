From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyfastnoisesimd: init at 0.4.2
Date: Tue, 30 Dec 2025 01:23:34 +0000
Message-ID: <458858.rc2652040175@nixpkgs.nixlore.dev>
In-Reply-To: <458858.patch.3a948bad5c57@nixpkgs.nixlore.dev>
References: <458858@nixpkgs.nixlore.dev> <458858.patch.3a948bad5c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458858#discussion_r2652040175
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfastnoisesimd/default.nix b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, numpy
> +}:
> +

```suggestion
{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  numpy,
}:

```
