From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sat, 17 Jan 2026 18:33:08 +0000
Message-ID: <481112.c3764191232@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-3764191232
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To explain what I mean with something going wrong:

```
/nix/store/lr6gfjfrg7a2sjin65cb0ql5crhbbapf-grub-2.14/sbin/grub-install: error:  `/nix/store/lr6gfjfrg7a2sjin65cb0ql5crhbbapf-grub-2.14/lib/grub/i386-pc/kernel.img' is miscompiled: its start address is 0x90b8 instead of 0x9000: ld.gold bug?.
```

Naturally, all tests will fail.
