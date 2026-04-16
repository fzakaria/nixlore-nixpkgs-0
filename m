From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] <deprecated> pam-db: init at 0.4.0-beta
Date: Thu, 16 Apr 2026 15:10:26 +0000
Message-ID: <510617.rc3094252357@nixpkgs.nixlore.dev>
In-Reply-To: <510617.patch.24542980a324@nixpkgs.nixlore.dev>
References: <510617@nixpkgs.nixlore.dev> <510617.patch.24542980a324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510617#discussion_r3094252357
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s/squix/package.nix b/pkgs/by-name/s/squix/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildGoModule,

This package is placed under `pkgs/by-name/s/squix`, but `pkgs/by-name` requires a lowercase 2-letter prefix directory derived from the attribute name (see `pkgs/by-name/README.md`). For `squix`, the prefix should be `sq`, so this should live at `pkgs/by-name/sq/squix/package.nix` (otherwise `nixpkgs-vet`/by-name checks will fail and the package may not be discoverable as `pkgs.squix`).
