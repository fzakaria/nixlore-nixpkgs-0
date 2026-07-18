From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Sat, 18 Jul 2026 19:49:58 +0000
Message-ID: <512118.c5012680784@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-5012680784
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you don't need to convince me that properly packaging plugins is a good idea. i'm still not convinced the cost to nixpkgs is justified by the amount of people who will actually use the plugins, especially since you need to be using obsidian through some other means than nixpkgs directly.

Is there some way to know how many people are using Obsidian? If not, it's going to be virtually impossible to know how many will want to configure Obsidian with Home Manager. I'd expect most people using Obsidian also use community plugins, but I don't have numbers to back that up.

But also, what do you mean by "you need to be using obsidian through some other means than nixpkgs directly"? I install Obsidian from nixpkgs.

Finally, considering how many packages are added to nixpkgs with no justification, I feel like having to provide justification for Obsidian plugins specifically is strange.
 
> also, this pr in its current state provides no documentation whatsoever on how to package and maintain something. that would be the baseline for discussing whether this can be merged imo. adding a first plugin (ideally a commonly used one such as dataview) would make a good example.

Good point, this PR should probably include an example plugin + theme. Dataview would be a good one.

> i still think it'd be better to have some proof of concept in a separate flake or similar first.

Fair. I know I saw one, and it was quite simple, but I can't recall where. @karaolidis, was there one in some of your HM work?
