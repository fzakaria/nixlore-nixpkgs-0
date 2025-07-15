From: "Australopio" <Australopio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Tue, 15 Jul 2025 01:56:13 +0000
Message-ID: <425231.c3071639599@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3071639599
X-GitHub-Login: Australopio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How exactly are you flashing the USB? Maybe the data is not actually written but only cached

The only way I found in Linux, well there's other way with Unetbootin, but I'm doing this with dd, and I have used it reliably every time so I don't know why this happens, then after wiping the drive and trying to burn any ISO it always returns the NixOS installer, very weird behavior, and when not used as an installation media all that appears after dev/zero and giving it a partition table is a "Lost+Found" with the drive showing it's actual size but completely unusable. I read something about cached data, I just overwrite the USB with any ISO I need, maybe not the recommended way, but makes me wonder because I had no issues before.
