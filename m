From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.xorg: deprecate package set
Date: Wed, 04 Feb 2026 11:41:30 +0000
Message-ID: <479724.r3750565645@nixpkgs.nixlore.dev>
In-Reply-To: <479724@nixpkgs.nixlore.dev>
References: <479724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479724#pullrequestreview-3750565645
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I thing we should flatten the aliases like this but that can be done in a follow up pr.

```diff
      ...
      ...
      xorg.callPackage = throw "The xorg package set has been moved to the top level.";
      xorg.fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
      xorg.libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
      xorg.newScope = throw "The xorg package set has been moved to the top level.";
      xorg.overrideScope = throw "The xorg package set has been moved to the top level.";
      xorg.packages = throw "The xorg package set has been moved to the top level.";
      xorg.xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
      xorg.xf86videoglint = throw ''
        The Xorg GLINT/Permedia video driver has been broken since xorg 21.
        see https://gitlab.freedesktop.org/xorg/driver/xf86-video-glint/-/issues/1''; # added 2025-12-13
      xorg.xf86videonewport = throw "The Xorg Newport video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
      xorg.xf86videotga = throw "The Xorg TGA (aka DEC 21030) video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
      xorg.xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
      xorg.xtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
      ...
      ...
```

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
