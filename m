From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 15:51:04 +0000
Message-ID: <479368.rc2691017718@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2691017718
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,213 @@
> [...]
> +      pkgs.libsecret
> +      pkgs.libsoup_3
> +      pkgs.gdk-pixbuf
> +      pkgs.glib
> +      pkgs.webkitgtk_4_1
> +      pkgs.xdg-utils
> +      # java runtime for the game
> +      pkgs.jdk25

The official server docs recommend temurin, is there a reason to use jdk25 instead?
