From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Fri, 27 Feb 2026 12:42:22 +0000
Message-ID: <493017.c3972763332@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3972763332
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@compguy284 can you please run the following commands and paste the output here (if any).

```bash
sudo efibootmgr -b 0003 -B
sudo efibootmgr -c -b 0003 -d /dev/nvme0n1 -p 1 -l \\efi\\limine\\BOOTX64.EFI -L Limine -o 0003,0002,0000,2001,3002,3003,2002,2004
```

This imitates the behavior of the script in full and will likely display a different error.
