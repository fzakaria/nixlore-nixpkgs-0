From: "Australopio" <Australopio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Tue, 15 Jul 2025 02:45:50 +0000
Message-ID: <425231.c3071709339@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3071709339
X-GitHub-Login: Australopio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. Could you list an exact `dd` command you're trying to run, as well as `lsblk`? I feel like you might accidentally override a partition instead of the entire disk

sudo dd if=/dev/zero of=/dev/sdb bs=4M status=progress conv=fsync

sudo dd if=/home/thllg/Downloads/slax-64bit-debian-12.2.0.iso of=/dev/sdb bs=4M status=progress conv=fsync

lsblk:
sdc      8:32   1  28,8G  0 disk 
└─sdc1   8:33   1  28,8G  0 part 
sr0     11:0    1  1024M  0 rom  
Now it's sdc...

I'm just a beginner, but I always use this, I just google them and no problems so far.
