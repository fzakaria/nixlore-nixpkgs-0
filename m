From: "alden" <alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 10 Jan 2026 22:30:48 +0000
Message-ID: <449939.c3733631110@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3733631110
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue described by @statusfailed on my HP Z2 G1a: ~black screen~ the below two lines for a few seconds and then back to bootloader. All is fine on 25.05 with kernel 6.12.58 LTS from nixpkgs `117cc7f94e8072499b0a7aa4c52084fa4e11cc9b` (Nov 20, 2025). I haven't experimented too closely, but I ran into this a few days later both when I tried to upgrade to a newer 25.05 (6.12.?) and to 25.11.

EDIT: I misremembered; I saw these two lines as well:
> wait, i forgot some key info: i got a couple lines of output when booting 6.12, but they only appeared for a second so I only got them partially from a blurry photo of my screen:
> 
> ```
> EFI stub: Loaded initrd from LINUX_EFI_INITRD_??_GUID device path
> EFI stub: Measured initrd data ??? PCR 9
> ```
> 
> then screen went black & back to bootloader after a short delay again.
