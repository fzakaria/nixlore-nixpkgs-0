From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: Sporadic boot issues with fsType="auto"
Date: Wed, 05 Aug 2026 14:32:36 +0000
Message-ID: <549440.c5193113148@nixpkgs.nixlore.dev>
In-Reply-To: <549440@nixpkgs.nixlore.dev>
References: <549440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549440#issuecomment-5193113148
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct in understanding that you're using grub2 as the bootloader on these machines?

Is ths mount failure happening in  initrd or after the initrd?

I don't really understand from your config why the initrd would be mounting `/boot` . that should only be happening if you set `neededForBoot = true;`

So I think something else is going on here.

Can you confirm that the failure to mounting is happening outside of the initrd?
