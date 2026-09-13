From: "Rockets31" <Rockets31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot NixOS Live ISO image from GRUB
Date: Sun, 13 Sep 2026 06:41:11 +0000
Message-ID: <459766.c5651720335@nixpkgs.nixlore.dev>
In-Reply-To: <459766@nixpkgs.nixlore.dev>
References: <459766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459766#issuecomment-5651720335
X-GitHub-Login: Rockets31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before vacation... a small showcase, why tools as ventoy do not work with different nixos iso files... I got support for some graphical & minimal versions, just a fast copy&paste in the grub-config files. Same setup as before (*.cfg.txt has to be nenamed to *.cfg).

 Supported iso versions:

nixos-graphical-26.05.590.ec942ba042da-x86_64-linux.iso
nixos-graphical-26.05.8409.f4f698677b11-x86_64-linux.iso
nixos-graphical-26.05.8477.062346a6d85b-x86_64-linux.iso
nixos-graphical-26.05.8538.d57af924f160-x86_64-linux.iso
nixos-graphical-26.05.8639.c5c4a43b0e80-x86_64-linux.iso
nixos-graphical-26.05.8772.5dfba6236110-x86_64-linux.iso
nixos-graphical-26.05.8846.a3116115851d-x86_64-linux.iso

nixos-minimal-26.05.8639.c5c4a43b0e80-x86_64-linux.iso
nixos-minimal-26.05.8846.a3116115851d-x86_64-linux.iso
nixos-minimal-26.05.8954.a5cc6f2c37bf-x86_64-linux.iso
nixos-minimal-26.05.9173.6713828a351e-x86_64-linux.iso
nixos-minimal-26.05.9227.c25784012c99-x86_64-linux.iso
nixos-minimal-26.05.9334.93108a538f07-x86_64-linux.iso

[nixos-26.05-multi.gz](https://github.com/user-attachments/files/32155965/nixos-26.05-multi.gz)
[nixos-26.05-multi-live.cfg.txt](https://github.com/user-attachments/files/32155971/nixos-26.05-multi-live.cfg.txt)
[nixos-26.05-multi-minimal.cfg.txt](https://github.com/user-attachments/files/32155970/nixos-26.05-multi-minimal.cfg.txt)
