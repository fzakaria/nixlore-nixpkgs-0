From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Tue, 13 Jan 2026 18:56:27 +0000
Message-ID: <479718.rc2687681103@nixpkgs.nixlore.dev>
In-Reply-To: <479718.rc2687613561@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev> <479718.rc2687613561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#discussion_r2687681103
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -15,6 +15,7 @@
>    xdg-desktop-portal-gtk,
>    kdotool,
>    udevCheckHook,
> +  gitUpdater,
>  }:
>  let
>    # We have to hardcode revision because upstream often create multiple releases for the same version number.

Yes, I hadn't noticed that.
