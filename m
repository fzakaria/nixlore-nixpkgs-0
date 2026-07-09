From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{parfive, drms, sunpy}: fixes
Date: Thu, 09 Jul 2026 17:52:16 +0000
Message-ID: <539760.rc3553702728@nixpkgs.nixlore.dev>
In-Reply-To: <539760.rc3550455078@nixpkgs.nixlore.dev>
References: <539760@nixpkgs.nixlore.dev> <539760.rc3550455078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539760#discussion_r3553702728
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Nice catch. I had gated test exclusions to Darwin originally then discovered they applied to all. Fixed.
