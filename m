From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.numba: unmark disabled
Date: Thu, 15 Jan 2026 15:19:34 +0000
Message-ID: <480276.rc2694812591@nixpkgs.nixlore.dev>
In-Reply-To: <480276.patch.8e7ccadf318a@nixpkgs.nixlore.dev>
References: <480276@nixpkgs.nixlore.dev> <480276.patch.8e7ccadf318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480276#discussion_r2694812591
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -37,8 +37,6 @@ buildPythonPackage rec {
>    pname = "numba";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.10" || pythonAtLeast "3.14";

Please move the disable one version further to 3.15 instead.
