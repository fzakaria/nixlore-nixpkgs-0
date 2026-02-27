From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Fri, 27 Feb 2026 06:17:33 +0000
Message-ID: <493017.c3971029653@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3971029653
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm having the same issue. here's the output i see when running a similar command.
```
sudo efibootmgr -c -b 0003 -d /dev/nvme0n1 -p 1 -l \\efi\\limine\\BOOTX64.EFI -L Limine -o 0003,0002,00
00,2001,3002,3003,2002,2004
efibootmgr: ** Warning ** : Boot0003 has same label Limine
efibootmgr: Cannot create Boot0003: already exists.
```
