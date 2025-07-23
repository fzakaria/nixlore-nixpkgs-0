From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy-adapter: init at 1.3.0
Date: Wed, 23 Jul 2025 14:48:43 +0000
Message-ID: <425813.rc2225849627@nixpkgs.nixlore.dev>
In-Reply-To: <425813.patch.cf18bddd6f16@nixpkgs.nixlore.dev>
References: <425813@nixpkgs.nixlore.dev> <425813.patch.cf18bddd6f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425813#discussion_r2225849627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  python3,
> +  fetchPypi,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
buildPythonPackage rec {
```
