From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkmanager,iwd: spotty internet connection
Date: Wed, 03 Sep 2025 19:03:45 +0000
Message-ID: <439914.c3250425385@nixpkgs.nixlore.dev>
In-Reply-To: <439914@nixpkgs.nixlore.dev>
References: <439914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439914#issuecomment-3250425385
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this perhaps due to a bug in the Linux kernel introduced in 6.16.2? Here's the fix posted on the mailing list: https://lore.kernel.org/all/20250827062322.4807-1-oscmaes92@gmail.com/. It seems like it would be backported to 6.16.5.

I'm facing the same issue on my Arch desktop with iwd & NetworkManager, and downgrading to 6.16.1 worked for me. Here's the Arch thread: https://bbs.archlinux.org/viewtopic.php?id=307847.
