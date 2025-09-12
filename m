From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Fri, 12 Sep 2025 13:53:52 +0000
Message-ID: <441439.rc2344337549@nixpkgs.nixlore.dev>
In-Reply-To: <441439.rc2343177941@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev> <441439.rc2343177941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#discussion_r2344337549
X-GitHub-Login: kolaente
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

Done
