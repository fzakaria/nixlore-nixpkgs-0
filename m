From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] Hardened Linux kernel updates 2025-10-28
Date: Fri, 31 Oct 2025 13:17:05 +0000
Message-ID: <456440.c3473052417@nixpkgs.nixlore.dev>
In-Reply-To: <456440@nixpkgs.nixlore.dev>
References: <456440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456440#issuecomment-3473052417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested building these?  Because 5.10 and 5.15 broke down right now:
https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.linuxKernel.kernels.linux_5_10_hardened.x86_64-linux
https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.linuxKernel.kernels.linux_5_15_hardened.x86_64-linux

EDIT: I don't need them.  These just jumped at me as mass failures (many jobs depending on them).
