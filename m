From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Wed, 11 Feb 2026 18:46:00 +0000
Message-ID: <464258.c3886263239@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3886263239
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an interesting obervation: After adding `nativeBuildInputs = [ cups ];`, `pkgsCross.aarch64-multiplatform.rollo-printer` builds successfully on my `x86_64-linux` machine.  It fails (with differing error messages) if one of the `cups` inclusions is ommitted.  Unfortunatelly, I can't build on a `aarch64-linux` machine, so I can't tell whether that observation carries over to a native build there.

[AUR seems to restrict itself to `x86_64`](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rollo-printer&id=c61d2594cc6cf754a3c6a96cb4aa30a12d9a864b#n8), so we might do the same .. but since the Rollo company also builds it for aarch, it should be possible in general.
