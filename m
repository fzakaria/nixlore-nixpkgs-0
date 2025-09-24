From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidamari: init at 3.6
Date: Wed, 24 Sep 2025 09:03:26 +0000
Message-ID: <440747.rc2375104903@nixpkgs.nixlore.dev>
In-Reply-To: <440747.rc2366180238@nixpkgs.nixlore.dev>
References: <440747@nixpkgs.nixlore.dev> <440747.rc2366180238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440747#discussion_r2375104903
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidamari/package.nix b/pkgs/by-name/hi/hidamari/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  webkitgtk_4_1,
> +  wrapGAppsHook3,
> +  xdg-user-dirs,
> +}:
> +let
> +  version = "3.6";
> +in
> +python3Packages.buildPythonApplication rec {

Sorry for the delay, done!
