From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 30 Jul 2026 07:58:29 +0000
Message-ID: <525356.rc3681002073@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3679694531@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3679694531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3681002073
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?
> +# snmpwalk
> +# svwar
> +# tnscmd10g
> +
> +python3Packages.buildPythonPackage (finalAttrs: {

Are you sure about the path? I found only the following in the official nixos [wiki](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines):

> Python libraries are called from python-packages.nix and packaged with [buildPythonPackage](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function). The expression of a library should be in pkgs/development/python-modules/<name>/default.nix.
