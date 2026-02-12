From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: add patch for CVE-2025-11021
Date: Thu, 12 Feb 2026 06:33:37 +0000
Message-ID: <489681.rc2797003583@nixpkgs.nixlore.dev>
In-Reply-To: <489681.r3788955157@nixpkgs.nixlore.dev>
References: <489681@nixpkgs.nixlore.dev> <489681.r3788955157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489681#discussion_r2797003583
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
> @@ -62,6 +62,11 @@ stdenv.mkDerivation rec {
>        url = "https://git.launchpad.net/ubuntu/+source/libsoup2.4/patch/?id=030e72420e8271299c324273f393d92f6d4bb53e";
>        hash = "sha256-0BEJpEKgjmKACf53lHMglxhmevKsSXR4ejEoTtr4wII=";
>      })
> +    (fetchpatch {
> +      name = "CVE-2025-11021.patch";
> +      url = "https://gitlab.gnome.org/GNOME/libsoup/-/commit/9e1a427d2f047439d0320defe1593e6352595788.patch";
> +      hash = "sha256-08WiDnqg4//y8uPhIcV6svWdpRo27FmW+6DHy4OEZk8=";
> +    })

It doesn't apply here.
```
applying patch /nix/store/mzj5bngnyrf5sprf03x5idqbbwg8m7il-CVE-2025-11021.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/libsoup/cookies/soup-cookie.c
|+++ b/libsoup/cookies/soup-cookie.c
--------------------------
```
