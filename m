From: "MFJoyBoy" <MFJoyBoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Online installation?
Date: Sat, 25 Oct 2025 11:14:44 +0000
Message-ID: <455283.c3446565123@nixpkgs.nixlore.dev>
In-Reply-To: <455283@nixpkgs.nixlore.dev>
References: <455283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455283#issuecomment-3446565123
X-GitHub-Login: MFJoyBoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, by default, NixOS Installer does require an internet connection to download all the system dependencies from Nixpkgs. the simplest way to install NixOS is to keep it online during installation.
> 
> but if you require zero internet connection, you probably want to take a look at [airgapped installation method](https://discourse.nixos.org/t/an-airgap-nixos-installer-with-batteries-included/50618) and an [example implementation](https://gitlab.com/misuzu/nixos-unattended-install-iso). this way, the generated ISO file will have everything you need to complete the installation, and it will work without an internet. for that to work, you will need a working computer with Nix installed. you can even use [Determinate Nix Installer](https://github.com/DeterminateSystems/nix-installer) to install Nix on a machine you will build your ISO on.
> 
> Pro Tip: you can include absolutely _everything_ you want into the ISO image!

so then why am i downloading an iso over 4GB? i expected an iso at this size to be complete and standalone
that iso look too big as a net installer, and it didn't work btw (with internet connection)
