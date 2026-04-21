From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Tue, 21 Apr 2026 22:11:50 +0000
Message-ID: <488429.c4292186809@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-4292186809
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp did you typo this?
> 
> 
> Your commit `nixos/power-management: run postBootCommands` says it runs `postBootCommands`, but this isn't true, you're running the `cfg.powerUpCommands` instead, which also conflicts with the systemd service name `post-boot`.

Hmm, seems like I might have mixed up the two indeed.

I guess we should rename the service then, I think that's the only thing we should actually correct now, right?

I'm pretty tired right now, feel free to put up a PR and ping me for review, or otherwise I'll try to do so myself later this week.
