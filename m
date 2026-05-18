From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.accounts-qml-module: init at 0.7-unstable-2023-10-28
Date: Mon, 18 May 2026 19:04:35 +0000
Message-ID: <514783.rc3261364243@nixpkgs.nixlore.dev>
In-Reply-To: <514783.rc3255349802@nixpkgs.nixlore.dev>
References: <514783@nixpkgs.nixlore.dev> <514783.rc3255349802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514783#discussion_r3261364243
X-GitHub-Login: OPNA2608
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

I suppose that's more correct, yeah.
