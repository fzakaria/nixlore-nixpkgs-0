From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 12:17:33 +0000
Message-ID: <557740.rc3889339334@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887824446@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887824446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3889339334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  python3,
> +  python3Packages,

> I put it as a modernization as it doesn't actually change the derivation. Can be renamed if preferred though.

Yes please rephrase the commit and reference https://github.com/NixOS/nixpkgs/issues/211340 in the commit message. This is not a mere modernization, at least not for all platforms.
