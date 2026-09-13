From: "Rockets31" <Rockets31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot NixOS Live ISO image from GRUB
Date: Sun, 13 Sep 2026 06:45:45 +0000
Message-ID: <459766.c5651740042@nixpkgs.nixlore.dev>
In-Reply-To: <459766@nixpkgs.nixlore.dev>
References: <459766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459766#issuecomment-5651740042
X-GitHub-Login: Rockets31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use `rd.systemd.mount-extra` to mount the iso in initrd (with systemd-boot). It's working.
> 
> ```
> options console=tty1 console=ttyS0,115200
> options rd.systemd.mount-extra=/dev/sda3:/run/iso-part
> options rd.systemd.mount-extra=/run/iso-part/nixos-minimal-26.05pre987561.1c3fe55ad329-x86_64-linux.iso:/run/iso:iso9660:loop
> options init=/nix/store/ddh894mnrppnwys3k1rvv5zghxhsvp2h-nixos-system-nixos-26.05pre987561.1c3fe55ad329/init root=fstab loglevel=4 lsm=landlock,yama,bpf
> ```

This won`t work, there is no kernel and no initramfs to be loaded... Where is the kernel & initramfs or what did I overlook?
