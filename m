From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: 26.2.0 can hard-hang Intel iGPUs (i915) with certain apps (e.g. firefox, WezTerm)
Date: Thu, 20 Aug 2026 05:55:27 +0000
Message-ID: <553285.c5351977989@nixpkgs.nixlore.dev>
In-Reply-To: <553285@nixpkgs.nixlore.dev>
References: <553285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553285#issuecomment-5351977989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.2.0...26.2 contains
```
c2b3fa93ec6 nir: Set info->fs.color_is_dual_source for DUAL_SRC_BLEND var locations
```
which should fix the linked issue, I think.  It should be contained in 26.2.1 which got delayed upstream but should happen in about half a day.
