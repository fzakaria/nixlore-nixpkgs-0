From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 25 Nov 2025 11:24:56 +0000
Message-ID: <445672.rc2559629361@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462011150@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462011150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2559629361
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -60,6 +59,11 @@ in
>    xhtml = null;
>    Win32 = null;
>  
> +  # Was only ever released for a few exact versions of ghc

Maybe @angerman can comment?
