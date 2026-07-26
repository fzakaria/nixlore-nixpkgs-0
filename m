From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Sun, 26 Jul 2026 10:57:47 +0000
Message-ID: <537781.c5083173337@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5083173337
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  [`linuxKernel.kernels.linux_5_15.x86_64-linux`](https://hydra.nixos.org/build/339185926) (114): TODO. looks like it needs a backport of https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/arch/x86/kvm/vmx/vmx_ops.h?id=0b5e7a16a0a79a3742f0df9e45bca46f01b40e6a.
> * [ ]  [`linuxKernel.kernels.linux_5_10.x86_64-linux`](https://hydra.nixos.org/build/339185914) (107): TODO. same as above.
> *

https://lore.kernel.org/stable/OSCPR01MB13468557BE10B1EAC08EAF183C6CD2@OSCPR01MB13468.jpnprd01.prod.outlook.com/

~~I'm assuming gcc 15 -> 16 will take a while and thus can wait for this to land. If this doesn't land soon enough for the switch, we can flip `KVM_WERROR = whenOlder "6.1" no;` instead~~ Should be in ~~5.10.263, 5.15.214 (there was at least one more-emergency bug fix) when these happen~~ some future version
