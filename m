From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 06:26:14 +0000
Message-ID: <538006.c4873175573@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4873175573
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just did an unstable upgrade from late May to yesterday's commits

Have you **rebooted**?  In particular, is the mesa version in `/run/opengl-driver` up to date as well as your packages?  e.g. run
```bash
realpath /run/opengl-driver/lib
```
(unless I'm mistaken, this symlink doesn't normally update on `nixos-rebuild switch` immediately)
