From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update LXQt to version 2.3.0
Date: Mon, 10 Nov 2025 11:45:54 +0000
Message-ID: <458971.rc2510184623@nixpkgs.nixlore.dev>
In-Reply-To: <458971.patch.758557d74b60@nixpkgs.nixlore.dev>
References: <458971@nixpkgs.nixlore.dev> <458971.patch.758557d74b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458971#discussion_r2510184623
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/qlipper/default.nix b/pkgs/desktops/lxqt/qlipper/default.nix
> @@ -12,7 +12,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "qlipper";
> -  version = "5.1.2-unstable-2025-10-29";
> +  version = "5.1.2";

@romildo Isn't this misleading? We are still picking an unstable version here to work with Qt 6.10.
