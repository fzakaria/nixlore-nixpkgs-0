From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CPU_HAS_LBT on loongarch64
Date: Sun, 04 Jan 2026 03:24:21 +0000
Message-ID: <476767.c3707581312@nixpkgs.nixlore.dev>
In-Reply-To: <476767@nixpkgs.nixlore.dev>
References: <476767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476767#issuecomment-3707581312
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know if it's safe to enable CPU_HAS_LBT for processors that don't have LBT?

Not that this really changes anything, but from a superficial grep of the code it looks like it *should* be safe? If that's the case the commit message could more accurately reflect the reasoning

https://github.com/torvalds/linux/blob/v6.19-rc1/arch/loongarch/include/asm/asmmacro.h#L57-L67
