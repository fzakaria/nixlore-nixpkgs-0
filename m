From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Tue, 13 Jan 2026 18:37:21 +0000
Message-ID: <479718.rc2687613561@nixpkgs.nixlore.dev>
In-Reply-To: <479718.patch.3d9f265b4105@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev> <479718.patch.3d9f265b4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#discussion_r2687613561
X-GitHub-Login: sifmelcara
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

Here we hardcodes the revision hash because in the past upstream force pushed to tags and breaks nixpkgs build. The update script probably don't work with this out of the box?

I'm OK with removing this hardcoded commit rev in order to make update script work, I think the benefit would outweigh the risk. Could you help do that? Thanks!
