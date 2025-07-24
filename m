From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatchet: init at 0.6.0
Date: Thu, 24 Jul 2025 20:28:34 +0000
Message-ID: <425716.rc2229510572@nixpkgs.nixlore.dev>
In-Reply-To: <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
References: <425716@nixpkgs.nixlore.dev> <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425716#discussion_r2229510572
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatchet/package.nix b/pkgs/by-name/ha/hatchet/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +  testers,

Please cleanup unused parameters.
