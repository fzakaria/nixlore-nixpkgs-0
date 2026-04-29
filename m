From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Wed, 29 Apr 2026 17:48:35 +0000
Message-ID: <477665.c4346161566@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-4346161566
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change [removed the rpi kernel build from Hydra](https://hydra.nixos.org/eval/1824175#tabs-removed), which means that now installing / updating NixOS on a Raspberry Pi takes _hours_ since it needs to compile the kernel from scratch, which is not a task pis are good at. Can this change please be reverted until and unless a properly cached replacement exists? Otherwise updating NixOS on an rpi will turn from a 10-minute task to an overnight "hope that pi isn't needed for anything critical, and you better point a fan at it so it doesn't melt" job, which effectively makes NixOS on rpi unusable.

Hours is an understatement 💀💀💀

https://github.com/user-attachments/assets/4c7fe0cc-2381-4c46-be47-d6997f7826c5

This change also breaks my GH actions workflow because the build now takes longer than the 6hr limit
