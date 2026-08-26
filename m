From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc: add loongarch64-linux support
Date: Wed, 26 Aug 2026 09:18:00 +0000
Message-ID: <556678.rc3861299936@nixpkgs.nixlore.dev>
In-Reply-To: <556678.patch.a23aa37dcfb1@nixpkgs.nixlore.dev>
References: <556678@nixpkgs.nixlore.dev> <556678.patch.a23aa37dcfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556678#discussion_r3861299936
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/ghc-9.10-hadrian-Enable-GHCi-on-all-platforms.patch b/pkgs/development/compilers/ghc/ghc-9.10-hadrian-Enable-GHCi-on-all-platforms.patch
> @@ -0,0 +1,42 @@
> [...]
> +-                anyTargetArch [ ArchX86, ArchX86_64, ArchPPC
> +-                              , ArchAArch64, ArchS390X
> +-                              , ArchPPC_64 ELF_V1, ArchPPC_64 ELF_V2
> +-                              , ArchRISCV64 ]
> +-                              <*> isArmTarget
> +-    return $ goodOs && goodArch
> ++    -- Enable GHCi on all platforms
> ++    return True

Hi,

Regarding the patches: instead of deleting everything, wouldn't it have been cleaner to simply add loongarch64 ?

Best Regards
