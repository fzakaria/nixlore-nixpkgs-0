From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-workspace-wallpapers: support all platforms
Date: Wed, 24 Jun 2026 08:46:49 +0000
Message-ID: <534813.rc3465754214@nixpkgs.nixlore.dev>
In-Reply-To: <534813.patch.e7420d4ab5b3@nixpkgs.nixlore.dev>
References: <534813@nixpkgs.nixlore.dev> <534813.patch.e7420d4ab5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534813#discussion_r3465754214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix b/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix
> @@ -1,9 +1,10 @@
> [...]
>    extra-cmake-modules,
> +  lib,
>  }:
>  mkKdeDerivation {
>    pname = "plasma-workspace-wallpapers";
> -
> +  meta.platforms = lib.platforms.all;
>    extraBuildInputs = [ extra-cmake-modules ];

```suggestion
  extraBuildInputs = [ extra-cmake-modules ];

  meta.platforms = lib.platforms.all;
```
