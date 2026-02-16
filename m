From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rpi-lgpio: init at 0.6
Date: Mon, 16 Feb 2026 09:38:05 +0000
Message-ID: <490783.rc2811490771@nixpkgs.nixlore.dev>
In-Reply-To: <490783.patch.ba50481881b4@nixpkgs.nixlore.dev>
References: <490783@nixpkgs.nixlore.dev> <490783.patch.ba50481881b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490783#discussion_r2811490771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpi-lgpio/default.nix b/pkgs/development/python-modules/rpi-lgpio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  lgpio,
> +}:
> +
> +buildPythonPackage rec {

Nowadays this is supported:


```suggestion
buildPythonPackage (finalAttrs: {
```
