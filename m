From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 15 Aug 2026 08:14:18 +0000
Message-ID: <510274.c5301322695@nixpkgs.nixlore.dev>
In-Reply-To: <510274@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#issuecomment-5301322695
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you very much for the last polish :)
I also get now what parts i was missing:
- I misremembered how  `inherit (attrSet);` worked
- Completely forgot about passthru, which then makes the let statement obsolete

Nice Lessons learned for me :)
