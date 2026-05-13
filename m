From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-execute-time:build from github source, fix build system
Date: Wed, 13 May 2026 21:13:26 +0000
Message-ID: <519888.rc3237481523@nixpkgs.nixlore.dev>
In-Reply-To: <519888.rc3237325069@nixpkgs.nixlore.dev>
References: <519888@nixpkgs.nixlore.dev> <519888.rc3237325069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519888#discussion_r3237481523
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
> @@ -21,6 +21,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail '"jupyterlab~=4.0.0"' ""

Fixed the double-replacement and discovered that was hiding the need for a new build system (hatching, and others). Merged in the build-from-github fix which sorts out the build system.
