From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 16:03:12 +0000
Message-ID: <575192.c6295290063@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6295290063
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had issues with ddcci as well 

```
❯ nix log /nix/store/lxhdvqlzq6a3z6snw93vdyjw3047ifrx-linux-7.2.11-modules.drv
   1 structuredAttrs is enabled
   2 created 156 symlinks in user environment
   3 structuredAttrs is enabled
   4 kernel version is 7.2.11
   5 cat: extra/ddcci-backlight.ko.cer: No such file or directory
   6 cat: extra/ddcci.ko.cer: No such file or directory
```
