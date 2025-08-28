From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-phosh: init at 0.0.4
Date: Thu, 28 Aug 2025 18:04:53 +0000
Message-ID: <437978.rc2308172324@nixpkgs.nixlore.dev>
In-Reply-To: <437978.patch.02af430cb107@nixpkgs.nixlore.dev>
References: <437978@nixpkgs.nixlore.dev> <437978.patch.02af430cb107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437978#discussion_r2308172324
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -2,6 +2,7 @@
>    config,
>    lib,
>    pkgs,
> +  maintainers,

Why this and not `lib.maintainers`? Is there a difference?
