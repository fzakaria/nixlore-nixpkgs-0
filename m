From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Sun, 19 Jul 2026 13:02:36 +0000
Message-ID: <512118.c5015816242@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-5015816242
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how do you feel about adding a withPlugins (like Python's withPackages) which would create an Obsidian with the relevant plugins installed as part of the base configuration, which could then be extended in individual vaults, all without HM? Is that something you'd be OK with adding?
> 
> Unfortunately due to the way obsidian manages plugins, I don't think something like this is possible. The home-manage module works by manually symlinking the plugins in declared workspaces.

:thinking: Maybe that means the plugins should be packaged in HM instead? If they even allow that?
