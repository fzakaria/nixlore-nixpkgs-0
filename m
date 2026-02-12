From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] invoiceplane: init at 1.7.0
Date: Thu, 12 Feb 2026 11:00:38 +0000
Message-ID: <489730.rc2798205608@nixpkgs.nixlore.dev>
In-Reply-To: <489730.patch.2aba42ddb773@nixpkgs.nixlore.dev>
References: <489730@nixpkgs.nixlore.dev> <489730.patch.2aba42ddb773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489730#discussion_r2798205608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  nixosTests,
> +  fetchYarnDeps,
> +  applyPatches,
> +  php,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  yarnInstallHook,
> +  grunt-cli,

That does not exist on stable, yet. Maybe it needs backporting, too?
