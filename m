From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] haskellPackages.ihp: pin to hasql 1.10
Date: Thu, 14 May 2026 10:56:58 +0000
Message-ID: <519795.rc3240856029@nixpkgs.nixlore.dev>
In-Reply-To: <519795.rc3240842951@nixpkgs.nixlore.dev>
References: <519795@nixpkgs.nixlore.dev> <519795.rc3240842951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519795#discussion_r3240856029
X-GitHub-Login: sternenseemann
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

Looks right from d14c80e68e023ac9aaefbd269a6dacf97d34a6cc.
