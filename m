From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Sat, 18 Jul 2026 13:39:55 +0000
Message-ID: <512118.c5011469000@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-5011469000
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you don't need to convince me that properly packaging plugins is a good idea.
i'm still not convinced the cost to nixpkgs is justified by the amount of people who will actually use the plugins, especially since you need to be using obsidian through some other means than nixpkgs directly.

also, this pr in its current state provides no documentation whatsoever on how to package and maintain something. that would be the baseline for discussing whether this can be merged imo.
adding a first plugin (ideally a commonly used one such as dataview) would make a good example.

i still think it'd be better to have some proof of concept in a separate flake or similar first.
