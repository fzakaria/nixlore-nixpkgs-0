From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.accounts-qml-module: init at 0.7-unstable-2023-10-28
Date: Sun, 17 May 2026 19:25:04 +0000
Message-ID: <514783.rc3255349802@nixpkgs.nixlore.dev>
In-Reply-To: <514783.patch.3a4ccef474de@nixpkgs.nixlore.dev>
References: <514783@nixpkgs.nixlore.dev> <514783.patch.3a4ccef474de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514783#discussion_r3255349802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -14,6 +14,9 @@
>    xvfb-run,
>  }:
>  
> +let
> +  withQt6 = lib.strings.versionAtLeast qtbase.version "6";

```suggestion
  withQt6 = lib.versions.major qtbase.version == "6";
```
normally we do this but no idea what is prefered
