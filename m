From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Sun, 02 Aug 2026 17:43:32 +0000
Message-ID: <542871.rc3699897852@nixpkgs.nixlore.dev>
In-Reply-To: <542871.rc3696946804@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.rc3696946804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3699897852
X-GitHub-Login: aduh95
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

Good catch!
