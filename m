From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycontrol4: 1.5.0 -> 1.6.0
Date: Wed, 04 Feb 2026 00:45:06 +0000
Message-ID: <486766.rc2761657418@nixpkgs.nixlore.dev>
In-Reply-To: <486766.rc2761643768@nixpkgs.nixlore.dev>
References: <486766@nixpkgs.nixlore.dev> <486766.rc2761643768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486766#discussion_r2761657418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
> @@ -12,24 +11,16 @@
>  
>  buildPythonPackage rec {
>    pname = "pycontrol4";
> -  version = "1.5.0";
> -
> -  disabled = pythonOlder "3.11";

Nobody will try to build Home Assistant with python310.
