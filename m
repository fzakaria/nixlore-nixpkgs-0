From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 16:19:07 +0000
Message-ID: <462560.rc2534718552@nixpkgs.nixlore.dev>
In-Reply-To: <462560.rc2534048383@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.rc2534048383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534718552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      #emaryn     # Seems he / she is no longer in maintainer list. Keeping this as a commment to give a credit :)
> +      pokon548
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +    ];
> +    platforms = [ "x86_64-linux" ];

aarch64-linux is tier 2 platform, which means you don't have the responsibility to do extensive test on the platform to prove it functions properly, instead you just have to make sure it builds.

https://github.com/NixOS/nixpkgs/blob/master/doc/using/platform-support.chapter.md#breakdown-sec-platform-breakdown
