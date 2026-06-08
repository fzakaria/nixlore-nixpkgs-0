From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: move USB_XHCI_TEGRA from lib/systems aarch64-multiplatform
Date: Mon, 08 Jun 2026 09:13:53 +0000
Message-ID: <529436.c4647146483@nixpkgs.nixlore.dev>
In-Reply-To: <529436@nixpkgs.nixlore.dev>
References: <529436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529436#issuecomment-4647146483
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if we could just move it out of lib/systems in this PR and if it does need to be removed do it in a follow up. If the removal needed to be reverted it will conflict as the next PR will remove all of the kernel config from lib/systems.
