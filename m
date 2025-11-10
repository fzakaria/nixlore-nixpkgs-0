From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update LXQt to version 2.3.0
Date: Mon, 10 Nov 2025 22:16:48 +0000
Message-ID: <458971.rc2512152693@nixpkgs.nixlore.dev>
In-Reply-To: <458971.rc2510184623@nixpkgs.nixlore.dev>
References: <458971@nixpkgs.nixlore.dev> <458971.rc2510184623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458971#discussion_r2512152693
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

The source didn't change, it's just mostly cosmetic (I noticed a "downgrade" when I updated my system, but it still built fine) - just restoring the `version` attribute should be enough?
