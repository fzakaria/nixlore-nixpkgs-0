From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: systematic crash on unlock session
Date: Tue, 18 Aug 2026 07:27:40 +0000
Message-ID: <550198.c5324995096@nixpkgs.nixlore.dev>
In-Reply-To: <550198@nixpkgs.nixlore.dev>
References: <550198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550198#issuecomment-5324995096
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Murazaki I tried your config in a vm with small modifications (removed nvidia drivers, programming.nix, steam, binary caches, bootloader settings, cachyos kernel), but could not reproduce the crash, I also tried to open a new window like @RustyNova016 suggested, but it did not crash either.

I cannot rule out that it is tied to my changes, but have some more questions:
- What graphics driver is librewolf running on?
- If it is running on the nvidia drivers, can you reproduce it with another gpu?
- Could you check journalctl/dmesg for oom-killer?
- Can you also reproduce it with librewolf-bin or the official appimage?
