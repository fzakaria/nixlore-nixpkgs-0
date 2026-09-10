From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudcompare: 2.13.2 -> 2.13.2-unstable-2026-08-21
Date: Thu, 10 Sep 2026 16:24:18 +0000
Message-ID: <555707.rc3981244697@nixpkgs.nixlore.dev>
In-Reply-To: <555707.rc3952869454@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev> <555707.rc3952869454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707#discussion_r3981244697
X-GitHub-Login: SuperSandro2000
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

I think the correct replacement for libsForQt5 is qt6Packages, that it works with qt6 is more by accident.
