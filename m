From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Fri, 06 Mar 2026 22:28:47 +0000
Message-ID: <493446.c4014499783@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-4014499783
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is crazy how laptops from 12 years ago had a more reliable suspend mechanism that nowadays machines.

I am sorry to hear about the force shutdown. Recently I also experienced the 100% CPU situation too and I also had to force shutdown; however, in my case it was not during suspend or with an active modem. Apparently, AMD CPUs get hot easily. Maybe you can look into https://github.com/kohlschuetter/zedk, which is a software that allows to unlock hidden menus. A member of the NixOS Matrix channel pointed it out to me. Their configuration is, and I quote, _"I disabled STT, STAPM, enabled CPPC, and set the "EPP Max Range" to 170 (0xAA), it now sits at 50C and runs faster."_. I would do some research before applying any settings. I will also look into this next month, as soon as I am less constrained from my duties.
