From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.qtile: 0.33.0 -> 0.34.0
Date: Mon, 01 Dec 2025 22:56:29 +0000
Message-ID: <464330.rc2579002646@nixpkgs.nixlore.dev>
In-Reply-To: <464330.rc2578223068@nixpkgs.nixlore.dev>
References: <464330@nixpkgs.nixlore.dev> <464330.rc2578223068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464330#discussion_r2579002646
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -85,13 +89,22 @@ buildPythonPackage rec {
> [...]
>      wayland
>      wlroots
>      xcbutilwm
>    ];
>  
> +  propagatedBuildInputs = [
> +    wayland-scanner
> +    wayland-protocols

```
Package wayland-scanner was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-scanner.pc'
to the PKG_CONFIG_PATH environment variable
No package 'wayland-scanner' found
Wayland backend requested but backend could not be built: [Errno 13] Permission denied: ''
```
