From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build x86_64-linux desktop with 32-bit pulseaudio anymore
Date: Sun, 01 Nov 2026 09:26:35 +0000
Message-ID: <581666.c6556096076@nixpkgs.nixlore.dev>
In-Reply-To: <581666@nixpkgs.nixlore.dev>
References: <581666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581666#issuecomment-6556096076
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsi686Linux.stdenv.buildPlatform` is set to `i686-linux` even if the actual build host is `x86_64-linux`.

This is expected, since `pkgsi686Linux` is meant to be a natively built i686 package set, much like `pkgsMusl` is the same for musl. Similarly, `pkgsMusl` is not the same as, for example, `pkgsCross.musl64`.
