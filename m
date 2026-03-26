From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 26 Mar 2026 18:31:53 +0000
Message-ID: <446307.c4137298837@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4137298837
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use zsh as a shell. I haven't tried using it in bash tbh.

Fully agree cscli itself should be gated but having to enter one's pwd on each completion is quite annoying and unseen of. Anyway I'll try the latest solution in a bit (I'm in the middle of a power cut at the moment... Grrr)

I wouldn't expect I was getting blocked because I've done much more  intense spamming of their online registration without any problem in the past, also the first rebuild was without having deleted my config files so it didn't need to do a registration and still blocked. Anyway I'll try again, sometimes a simple reboot does wonders.

I have my doubts that removing the user will work, unless there is a way to also have dynamic user work in etc. Maybe this could be achieved by moving the contents of etc into var, if crowdsec supports it fully. But in theory I'd rather stick with the "expected" setup, to avoid bugs but also for maintainability, going forward.

Thanks for the RFC link, so I was indeed missing something.
