From: "auipga" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: no icon
Date: Sun, 04 Jan 2026 15:13:26 +0000
Message-ID: <472916.c3708170106@nixpkgs.nixlore.dev>
In-Reply-To: <472916@nixpkgs.nixlore.dev>
References: <472916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472916#issuecomment-3708170106
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some finding:
Arch Linux / AUR converts the `0x0` image for each resolution.
See lines 55-63: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=lmstudio#n55
