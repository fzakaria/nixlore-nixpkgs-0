From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Tue, 23 Jun 2026 16:55:24 +0000
Message-ID: <534574.c4781523752@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-4781523752
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
● fwupd-efi.service - Sign fwupd EFI app for secure boot
     Loaded: loaded (/etc/systemd/system/fwupd-efi.service; enabled; preset: ignored)
     Active: active (exited) since Tue 2026-06-23 14:40:20 CEST; 1h 45min ago
 Invocation: 1309c5d206a54c2c80afd9eb114b38c4
    Process: 3934 ExecStart=/nix/store/n2xxzgh0zz910hi2drg36j04gfiqg5r9-unit-script-fwupd-efi-start/bin/fwupd-efi-start (code=exited, status=0/SUCCESS)
   Main PID: 3934 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 22M read, 0B written
   Mem peak: 13.9M
        CPU: 33ms

Jun 23 14:40:20 babylon5 systemd[1]: Starting Sign fwupd EFI app for secure boot...
Jun 23 14:40:20 babylon5 fwupd-efi-start[3939]: ✓ Signed /run/fwupd-efi/fwupdx64.efi.signed
Jun 23 14:40:20 babylon5 systemd[1]: Finished Sign fwupd EFI app for secure boot.
```

I'll post if it worked
