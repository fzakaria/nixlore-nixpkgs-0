From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Wed, 03 Dec 2025 13:51:02 +0000
Message-ID: <458358.c3606955789@nixpkgs.nixlore.dev>
In-Reply-To: <458358@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#issuecomment-3606955789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the situation and it seems they work on [upstream support](https://github.com/MorseMicro/morse_driver/pull/7#issuecomment-3526146199) and cannot accept this patch for some compliance reason (missing CLA process).

Other nix community folks also failed to build this: https://community.morsemicro.com/t/fail-to-compile-morse-driver-for-rv1106-kernel/932/6

So hopefully this mean we can limit this kernel module at some point to old linux kernel versions? Or just drop it at this point? I am willing to accept this patch, if we get also future fixes from @govindsi .
