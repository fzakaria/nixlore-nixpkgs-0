From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Sat, 01 Aug 2026 23:47:26 +0000
Message-ID: <542871.rc3696946804@nixpkgs.nixlore.dev>
In-Reply-To: <542871.patch.21020ff8377e@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.patch.21020ff8377e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3696946804
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -5,8 +5,8 @@
>    xvfb-run,
>    util-linux,
>    gettext,
> -  gfortran,
>    libiconv,
> +  removeReferencesTo,

```suggestion
```
Leftover?
