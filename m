From: "aleixrocks" <aleixrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installation-media: cannot boot in UEFI mode
Date: Thu, 28 Aug 2025 19:43:00 +0000
Message-ID: <427235.c3234731952@nixpkgs.nixlore.dev>
In-Reply-To: <427235@nixpkgs.nixlore.dev>
References: <427235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427235#issuecomment-3234731952
X-GitHub-Login: aleixrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, but my board is an x99-k9 from Machinist. I could not boot a nixos live USB with UEFI, but I could with BIOS. I tested the current 2025.05 and also created my own from nixpkgs-unstable. My mobo could boot with UEFI and an archlinux live USB without issues. In nixos UEFI mode, I could see the initial live USB menu, but the screen went black as soon as I pressed enter+any other key.

I could install nixos with UEFI after booting the live USB with legacy BIOS support.
