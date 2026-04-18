From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Sat, 18 Apr 2026 10:19:21 +0000
Message-ID: <510065.rc3104996973@nixpkgs.nixlore.dev>
In-Reply-To: <510065.r4134172322@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev> <510065.r4134172322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#discussion_r3104996973
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -251,6 +251,7 @@ in
>  
>    m68k = mapTestOnCross systems.examples.m68k linuxCommon;
>    arc = mapTestOnCross systems.examples.arc linuxCommon;
> +  sh4 = mapTestOnCross systems.examples.sh4 linuxCommon;

Do we really need to build this on Hydra? What's the use case for this?
