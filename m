From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-x: init at 0.6
Date: Sun, 16 Aug 2026 08:22:23 +0000
Message-ID: <552848.rc3791319690@nixpkgs.nixlore.dev>
In-Reply-To: <552848.patch.aa4a6a502490@nixpkgs.nixlore.dev>
References: <552848@nixpkgs.nixlore.dev> <552848.patch.aa4a6a502490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552848#discussion_r3791319690
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-x/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  gitUpdater,
> +}:
> +melpaBuild {
> +  pname = "eglot-x";
> +  version = "0.6";

Please use unstable version.  See my comments in #552840

Also apply to your other PRs
