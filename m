From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: Sporadic boot issues with fsType="auto"
Date: Fri, 14 Aug 2026 07:02:32 +0000
Message-ID: <549440.c5290497858@nixpkgs.nixlore.dev>
In-Reply-To: <549440@nixpkgs.nixlore.dev>
References: <549440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549440#issuecomment-5290497858
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait.

Yes, we use grub2 (unfortunately :/). I read the logs again, and this issue happens after the initrd (however we did not have the problem with NixOS 25.11, I thought this maybe correlates to systemd initrd being the default, but I cannot confirm this).
The full logs are here: https://gist.github.com/leona-ya/d05d1d468f831256ac8420b8be7edf66

So, maybe this is some totally other bug/behavior :/
