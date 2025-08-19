From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Tue, 19 Aug 2025 01:19:12 +0000
Message-ID: <434850.rc2283806575@nixpkgs.nixlore.dev>
In-Reply-To: <434850.patch.fd5eb3ffc352@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev> <434850.patch.fd5eb3ffc352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850#discussion_r2283806575
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  trivialBuild,
> +  howm,
> +}:
> +
> +trivialBuild {

Please use `melpaBuild` like other packages in `manual-packages` dir.  See #278925.

BTW, I am wondering why `trivialBuild` seems to be used more in the wild.
