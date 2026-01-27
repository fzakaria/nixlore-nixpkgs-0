From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Tue, 27 Jan 2026 18:15:19 +0000
Message-ID: <471442.rc2733260264@nixpkgs.nixlore.dev>
In-Reply-To: <471442.rc2733161924@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev> <471442.rc2733161924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#discussion_r2733260264
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  glaze,
> +  aquamarine,
> +  hyprgraphics,
> +  cairo,
> +  nix-update-script,
> +}:
> +
> +gcc15Stdenv.mkDerivation (finalAttrs: {

It was necessary before gcc15 became the default. Now it's technically no longer necessary, but I still think it should be kept for consistency with the other hyprland packages.
