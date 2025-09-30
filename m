From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Tue, 30 Sep 2025 02:28:46 +0000
Message-ID: <445674.rc2389687648@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2387105839@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2387105839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2389687648
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -4,68 +4,101 @@
> [...]
> +      # Uses LISPDIR substitution var
> +      ./0000-cask-lispdir.diff
> +      # Use Nix provided dependencies instead of letting Cask bootstrap itself
> +      (replaceVars ./0001-cask-bootstrap.diff {
> +        inherit deps-mod load-path-mod native-load-path-mod;
> +      })
> +      # Disable function that uses cask-bootstrap-dir to update Cask in-place
> +      ./0002-cask-cli-upgrade-cask-disable.diff

I have merged them.
