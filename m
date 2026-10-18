From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efitools: add riscv64-linux support
Date: Sun, 18 Oct 2026 14:33:03 +0000
Message-ID: <575621.c6251128473@nixpkgs.nixlore.dev>
In-Reply-To: <575621@nixpkgs.nixlore.dev>
References: <575621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575621#issuecomment-6251128473
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this patch also help? https://salsa.debian.org/efi-team/efitools/-/raw/debian/1.9.2-6/debian/patches/allow-riscv64-build.patch?ref_type=tags

Hi,

Only first hunk is needed.
Th second hunk is not needed in nixpkgs because we have gnu-efi 4.0.2 & binutils 2.46.
Same as aarch64.

```
-ifeq ($(ARCH),aarch64)
-  LDFLAGS += --defsym=EFI_SUBSYSTEM=0x0a
-  FORMAT = -O binary
-endif
```

Best Regards
