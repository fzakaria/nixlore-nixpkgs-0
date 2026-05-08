From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Fri, 08 May 2026 17:33:34 +0000
Message-ID: <494239.rc3210318869@nixpkgs.nixlore.dev>
In-Reply-To: <494239.rc3210299624@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.rc3210299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3210318869
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -27,7 +27,7 @@
>  buildPythonPackage (finalAttrs: {
>    pname = "nanobind";
>    version = "2.12.0";
> -  pyproject = true;
> +  pyproject = false;

Yeah, that's why I had a nanobind package in `by-name` that just inherited a ton from the python version.
