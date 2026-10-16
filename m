From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: CONFIG_USB_ONBOARD_DEV must match CONFIG_USB
Date: Fri, 16 Oct 2026 09:28:54 +0000
Message-ID: <572630.c6212462361@nixpkgs.nixlore.dev>
In-Reply-To: <572630@nixpkgs.nixlore.dev>
References: <572630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572630#issuecomment-6212462361
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dove a bit into the git history of the driver. Since it went through 24 rounds of review and has seen alot of attention from core developers like gregkh i think its reasonable to assume that upstream doesnt know how this can be fixed. It seems non-trivial at the very least.

The supposed automatic match mentioned in its Kconfig happens in https://github.com/torvalds/linux/blob/master/drivers/usb/core/Makefile#L19-L21. I have yet to understand how it works.

Heres the final version of the introductory series for reference: https://lore.kernel.org/all/20220630193530.2608178-1-mka@chromium.org/
