From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Sat, 18 Apr 2026 17:43:37 +0000
Message-ID: <506626.c4274242774@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#issuecomment-4274242774
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got it running on my machine, need some real-world testing. Any suggestions appreciated.
> 
> Note that you may see `Open /proc/sys/kernel/sched_itmt_enabled failed` warning, it's likely an unsupported feature now, see [intel/intel-lpmd#71](https://github.com/intel/intel-lpmd/issues/71).

Hi, you need to maintain the latest branch (master), intel merged lots of fixes including ITMT.
Moreover, module options can be expanded, you can inspire from my downstream flake as well:
https://github.com/dmfrpro/intel-lpmd-flake/blob/main/module.nix
