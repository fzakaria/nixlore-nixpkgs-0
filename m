From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: 147.0.10 -> 149.0.5
Date: Sat, 20 Jun 2026 05:43:08 +0000
Message-ID: <522930.c4756626737@nixpkgs.nixlore.dev>
In-Reply-To: <522930@nixpkgs.nixlore.dev>
References: <522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522930#issuecomment-4756626737
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding this package, could it be improved by providing a `lib` output. I don't know how much this is standard, but I'm trying to package the new version of `jellyfin-desktop`, and I have to resort to this hack https://github.com/xaltsc/jellyfin-desktop/blob/6e6520bfba828f59c749cc772273619b8e031c48/dev/nix/package/_package.nix#L33 to make it available to the compiler.

This issue doesn't seem to happen on Arch, where the following `PKGBUILD` https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=jellyfin-desktop-git doesn't bother with this.
