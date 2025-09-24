From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Wed, 24 Sep 2025 15:43:11 +0000
Message-ID: <445407.c3329539398@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#issuecomment-3329539398
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @auscyber,
> 
> Thanks for working on this! I was curious why the files (e.g. `._embedded.provisionprofile`) need to be removed, so I tried unpacking the payload locally on macOS. The system default cpio there is actually bsdcpio (from libarchive, not GNU cpio), and with that tool the extra files are not created in the first place.
> 
> This suggests that explicitly using bsdcpio might avoid the need for manual cleanup.
> 
> What do you think?

i think that's really great, i changed it to use bsdcpio and it seems to work perfectly without having to rremmmove thee  weird files
