From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-add: update patch
Date: Sun, 26 Jul 2026 08:52:55 +0000
Message-ID: <543503.rc3652133479@nixpkgs.nixlore.dev>
In-Reply-To: <543503@nixpkgs.nixlore.dev>
References: <543503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543503#discussion_r3652133479
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -25,6 +25,7 @@
>  # not work.
>  # keep-sorted start skip_lines=1 case=no numeric=yes
>  default-package-overrides:
> +  - cabal-add == 0.2

Needs a comment explaining the why so that we know when we can (try to) remove it.
