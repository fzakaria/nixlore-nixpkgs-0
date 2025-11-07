From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] Update dogtail and add gnome-ponytail-daemon
Date: Fri, 07 Nov 2025 05:41:47 +0000
Message-ID: <446934.rc2501758393@nixpkgs.nixlore.dev>
In-Reply-To: <446934.patch.d5d3239b3144@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev> <446934.patch.d5d3239b3144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934#discussion_r2501758393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pyatspi,
> +  pycairo,
> +  dbus-python,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ponytail";
> +  version = "0.0.12-dev";

Please follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.
