From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Fri, 06 Feb 2026 11:59:56 +0000
Message-ID: <467150.rc2773787917@nixpkgs.nixlore.dev>
In-Reply-To: <467150.rc2769432414@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.rc2769432414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2773787917
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/default.nix b/pkgs/development/python-modules/saxonche/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  python,
> +  stdenv,
> +  zlib,
> +}:
> +let
> +  pythonVersionNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;

This function doesn't accept a string
