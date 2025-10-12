From: "8bitbuddhist" <8bitbuddhist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 12 Oct 2025 02:49:53 +0000
Message-ID: <449939.c3393863950@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393863950
X-GitHub-Login: 8bitbuddhist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be great to have at least one report where our combination is running fine with no issues. Otherwise I'm running out of ideas. And I have no real clue how to debug systemd-boot itself. That's way out of my comfort zone...
> 
> [@8bitbuddhist](https://github.com/8bitbuddhist) You managed to boot the 6.17 kernel on a Surface Pro 9 (same device as mine) and also used systemd-boot, right?

Yep, using systemd-boot, Lanzaboote (SecureBoot), and TPM. I'm using a handful of unstable packages, but all the core packages are 25.05.

Host config: https://codeberg.org/8bitbuddhist/nixconf/src/branch/main/hosts/Khanda/hardware-configuration.nix
Bootloader config: https://codeberg.org/8bitbuddhist/nixconf/src/commit/736cee116f9f199802856b6c72f50e7d1ae95a7e/modules/system/bootloader.nix#L29
