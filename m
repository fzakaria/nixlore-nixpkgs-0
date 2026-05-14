From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] haskellPackages.ihp: pin to hasql 1.10
Date: Thu, 14 May 2026 11:00:26 +0000
Message-ID: <519795.rc3240872595@nixpkgs.nixlore.dev>
In-Reply-To: <519795.rc3240842951@nixpkgs.nixlore.dev>
References: <519795@nixpkgs.nixlore.dev> <519795.rc3240842951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519795#discussion_r3240872595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -134,8 +134,6 @@ self: super:
>        + (oldAttrs.preCompileBuildDriver or "");
>      }) super.llvm-hs;
>  
> -    sym = markBroken super.sym;
> -

Yeah, I'm just not sure where that change was lost along the way.
