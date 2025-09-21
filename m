From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/memtest86: Does not function with non-default ESP mount point.
Date: Sun, 21 Sep 2025 02:48:23 +0000
Message-ID: <444841.c3315453742@nixpkgs.nixlore.dev>
In-Reply-To: <444841@nixpkgs.nixlore.dev>
References: <444841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444841#issuecomment-3315453742
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
At grub menu, press `c` for grub console, then type in:
```
linux /boot/efi/memtest86.bin
boot
```
