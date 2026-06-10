From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-middleware-csp: jailbreak & unbreak
Date: Wed, 10 Jun 2026 09:41:20 +0000
Message-ID: <529859.rc3387146919@nixpkgs.nixlore.dev>
In-Reply-To: <529859.rc3386983711@nixpkgs.nixlore.dev>
References: <529859@nixpkgs.nixlore.dev> <529859.rc3386983711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529859#discussion_r3387146919
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1165,6 +1165,9 @@ with haskellLib;
>      hz3
>      ;
> 
> +  # 2026-06-10: Too strict bounds on template-haskell <2.23 and time <1.13
> +  yesod-middleware-csp = doJailbreak super.yesod-middleware-csp;

Done
