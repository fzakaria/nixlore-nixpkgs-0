From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Mon, 07 Sep 2026 22:17:06 +0000
Message-ID: <555707.rc3952869454@nixpkgs.nixlore.dev>
In-Reply-To: <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev> <555707.patch.e6bb426ee84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707#discussion_r3952869454
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
> @@ -15,39 +14,38 @@
>    laszip,
>    mpfr,
>    pcl,
> -  libsForQt5,
> +  qt6Packages,

I had done a similar update in June in my own (not yet pushed) tree.

For some reason I ended up with `qt6` here instead of `qt6Packages` -- is one better than another?cloudcompare-2.13.2-unstable-2026-07-22-hidapi-from-nixpkgs
