From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Mon, 28 Sep 2026 09:30:56 +0000
Message-ID: <567657.rc4120562254@nixpkgs.nixlore.dev>
In-Reply-To: <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4120562254
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    (fetchurl {
> +      url = "mirror://sourceforge/wize/blt-src-${finalAttrs.version}.zip";
> +      hash = "sha256-bsd49Y9g8X4kEVbQDn5sp5k4/0D9Yd99I83t/n7EmUM=";
> +    })
> +
> +    # Debian maintains a hefty set of patches
> +    (fetchurl {
> +      url = "http://deb.debian.org/debian/pool/main/b/blt/blt_${finalAttrs.version}+dfsg-10.debian.tar.xz";

```suggestion
      url = "https://deb.debian.org/debian/pool/main/b/blt/blt_${finalAttrs.version}+dfsg-10.debian.tar.xz";
```
