From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:18:02 +0000
Message-ID: <557740.rc3887824446@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.101c6eb5a6d4@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.101c6eb5a6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887824446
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

Also, this is not a mere modernization. The main reason for this diff is actually https://github.com/NixOS/nixpkgs/issues/211340 - which is not merely semantic.
