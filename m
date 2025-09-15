From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.nethack: init
Date: Mon, 15 Sep 2025 00:49:12 +0000
Message-ID: <442997.rc2347689224@nixpkgs.nixlore.dev>
In-Reply-To: <442997.rc2347638456@nixpkgs.nixlore.dev>
References: <442997@nixpkgs.nixlore.dev> <442997.rc2347638456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442997#discussion_r2347689224
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  nethack,
> +  gzip,
> +}:
> +melpaBuild (
> +  finalAttrs:
> +  let
> +    nethack-emacs = nethack.overrideAttrs (prev: {

I didn't realize its use was discouraged, thank you for pointing that out!
