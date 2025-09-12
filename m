From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Fri, 12 Sep 2025 06:49:30 +0000
Message-ID: <441439.rc2343177941@nixpkgs.nixlore.dev>
In-Reply-To: <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev> <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#discussion_r2343177941
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abra/package.nix b/pkgs/by-name/ab/abra/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchgit,
> +}:
> +
> +buildGoModule rec {

prefer finalAttrs instead
