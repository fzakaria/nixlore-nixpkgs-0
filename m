From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efitools
Date: Thu, 23 Apr 2026 21:59:53 +0000
Message-ID: <512925.c4308525646@nixpkgs.nixlore.dev>
In-Reply-To: <512925@nixpkgs.nixlore.dev>
References: <512925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512925#issuecomment-4308525646
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian maintainers also ran into this and wrote a patch to fix it: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1122408

https://salsa.debian.org/efi-team/efitools/-/blob/b2d129ff3e3f9fd0dc86af82b37b1d6062a286e0/debian/patches/objcopy-output-target.patch
