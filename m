From: "karol-broda" <karol-broda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 21:06:17 +0000
Message-ID: <479368.rc2683909434@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2683859810@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2683859810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2683909434
X-GitHub-Login: karol-broda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  glib,
> +  webkitgtk_4_1,
> +  xdg-utils,
> +}:
> +
> +let
> +  version = "2026.01.12.e43ec47";
> +  versionHyphenated = "2026.01.12-e43ec47";

maybe doing it the other way around would work better, like using the hyphenated one as the "source" and replacing all dashes with dots?
