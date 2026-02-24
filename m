From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 24 Feb 2026 09:46:49 +0000
Message-ID: <475922.rc2845688461@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2845688461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2444,6 +2444,52 @@ with haskellLib;
> [...]
> +        pservers-grad-14-b.svg \
> +        pservers-grad-15-b.svg \
> +        pservers-grad-16-b.svg \
> +        pservers-grad-22-b.svg \
> +      ; do
> +        mv test/bad/$f test/good/$f
> +      done
> +    '';

I don't understand why these files are moved manually. Isn't this done by the patch below anyway?
