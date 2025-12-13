From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.qemu-user
Date: Sat, 13 Dec 2025 15:14:34 +0000
Message-ID: <464805.c3649528776@nixpkgs.nixlore.dev>
In-Reply-To: <464805@nixpkgs.nixlore.dev>
References: <464805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464805#issuecomment-3649528776
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on aarch64 NixOS 25.11 with `nix shell nixpkgs#pkgs.pkgsStatic.qemu-user`. I also discovered this when I set up `boot.binfmt.emulatedSystems = ["x86_64-linux"]` on my aarch64 system.
