From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Sun, 19 Apr 2026 15:43:25 +0000
Message-ID: <510065.rc3107079070@nixpkgs.nixlore.dev>
In-Reply-To: <510065.rc3104996973@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev> <510065.rc3104996973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#discussion_r3107079070
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -251,6 +251,7 @@ in
>  
>    m68k = mapTestOnCross systems.examples.m68k linuxCommon;
>    arc = mapTestOnCross systems.examples.arc linuxCommon;
> +  sh4 = mapTestOnCross systems.examples.sh4 linuxCommon;

We could, however this be mainly for embedded development. But this should be done in another pr if it's considered.
