From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Thu, 26 Feb 2026 09:43:06 +0000
Message-ID: <475922.rc2858009872@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2845688461@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2845688461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2858009872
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

> You talk as if the patch and renaming is expected to work. Am I doing something wrong?

I'm not sure. I remember observing this once in the past as well - but I thought that only happened with `fetchpatch` and `fetchpatch2` had fixed that in my case.

According to https://github.com/NixOS/nixpkgs/issues/266556#issue-1986626967 it's not fixed in fetchpatch2 either.
