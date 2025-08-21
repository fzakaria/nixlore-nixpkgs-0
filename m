From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: restart on failure and with delay
Date: Thu, 21 Aug 2025 11:03:32 +0000
Message-ID: <435089.c3210063542@nixpkgs.nixlore.dev>
In-Reply-To: <435089@nixpkgs.nixlore.dev>
References: <435089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435089#issuecomment-3210063542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. TBH I'm not using the timer at all due to the service often detecting me in a false timezone, so I can't approve this fixes the issue for me. You are aware that the change you performed here could be done on your local config too? Without a Nixpkgs PR? I was also wondering, this is kind of a common scenario:

- https://unix.stackexchange.com/a/417839/135796
- https://unix.stackexchange.com/questions/669258/how-to-make-a-systemd-timer-depend-on-internet-connectivity
- https://bbs.archlinux.org/viewtopic.php?pid=2051534#p2051534

I don't like forcing people these pretty specific restart settings, when they can set them easily themselves.
