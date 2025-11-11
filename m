From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Tue, 11 Nov 2025 10:27:53 +0000
Message-ID: <458794.c3516147720@nixpkgs.nixlore.dev>
In-Reply-To: <458794@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#issuecomment-3516147720
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some quirks partaking to 7680x2160p@240hz which was originally the reason I was this eager to bump/test:
- https://github.com/NVIDIA/open-gpu-kernel-modules/issues/816#issuecomment-3488571587

The mode was fixed for this release, but it still has quirks.

1. Hard crash if using Adaptive Sync
2. Rebooting in this mode will often boot me into black screen (no display out after reboot). If set to this display mode. Need to boot from shutdown.

But this only concerns a display mode that was not available before FWIW.
There's only one (that I know of) display in the world with this mode/resolution.
