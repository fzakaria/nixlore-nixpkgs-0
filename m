From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: fix build with newer python version
Date: Wed, 25 Feb 2026 23:30:38 +0000
Message-ID: <493932.rc2856020372@nixpkgs.nixlore.dev>
In-Reply-To: <493932.rc2855268306@nixpkgs.nixlore.dev>
References: <493932@nixpkgs.nixlore.dev> <493932.rc2855268306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493932#discussion_r2856020372
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
> @@ -66,18 +66,19 @@ python311Packages.buildPythonApplication (finalAttrs: {
> [...]
> -  propagatedBuildInputs = with python311Packages; [
> +  propagatedBuildInputs = with python313Packages; [
>      dbus-python
>      pycairo
>      pygobject3
>      setuptools-scm
>      pyyaml
> +    distutils

Added -- out of curiousity, what is `build-system`? Seems like something unique to `buildPythonApplication`?
