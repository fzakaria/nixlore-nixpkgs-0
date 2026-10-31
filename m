From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sat, 31 Oct 2026 19:00:32 +0000
Message-ID: <575192.c6547793418@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6547793418
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected package: `nxp-pn5xx` used by `hardware.nfc-nci`.

https://github.com/NixOS/nixpkgs/blob/beda8c6b8f635130b3971b5d56c7365c3b4d1922/nixos/modules/hardware/nfc-nci.nix#L180-L182

Build log for `linux-7.2.13-modules`:

```
structuredAttrs is enabled
created 377 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.2.13
cat: kernel/drivers/nfc/pn5xx_i2c.ko.cer: No such file or directory
```
