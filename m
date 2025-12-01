From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.qtile: 0.33.0 -> 0.34.0
Date: Mon, 01 Dec 2025 18:40:03 +0000
Message-ID: <464330.rc2578223068@nixpkgs.nixlore.dev>
In-Reply-To: <464330.patch.1da6cbd149a1@nixpkgs.nixlore.dev>
References: <464330@nixpkgs.nixlore.dev> <464330.patch.1da6cbd149a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464330#discussion_r2578223068
X-GitHub-Login: SuperSandro2000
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

```suggestion
  propagatedNativeBuildInputs = [
    wayland-scanner
  ];

  propagatedBuildInputs = [
    wayland-protocols
```
