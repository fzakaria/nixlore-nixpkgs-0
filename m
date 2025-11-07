From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] Update dogtail and add gnome-ponytail-daemon
Date: Fri, 07 Nov 2025 05:41:19 +0000
Message-ID: <446934.rc2501757572@nixpkgs.nixlore.dev>
In-Reply-To: <446934.patch.08224f36d3a5@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev> <446934.patch.08224f36d3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934#discussion_r2501757572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
> @@ -43,13 +40,16 @@ buildPythonPackage {
>      dbus
>      xvfb-run
>      wrapGAppsHook3
> -  ]; # for setup hooks
> +    setuptools
> +  ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
