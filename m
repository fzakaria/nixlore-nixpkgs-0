From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: systematic crash on unlock session
Date: Tue, 18 Aug 2026 14:46:38 +0000
Message-ID: <550198.c5329852379@nixpkgs.nixlore.dev>
In-Reply-To: <550198@nixpkgs.nixlore.dev>
References: <550198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550198#issuecomment-5329852379
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot rule out that it is tied to my changes, but have some more questions:
> 
>     * What graphics driver is librewolf running on?
> 

I'm running exclusively on Nvidia drivers. I'm on the feature branch (610) but did not see a lot of issues while using game engine editors. Maybe it is linked to video decoding ?

>     * If it is running on the nvidia drivers, can you reproduce it with another gpu?
> 

Unfortunately I don't have another GPU. I could try on another machine.

>     * Could you check journalctl/dmesg for oom-killer?
> 

Did not find anything in dmesg regarding oom or killer for now, I will try again when the bug shows up.

>     * Can you also reproduce it with librewolf-bin or the official appimage?

I'll check if I can
