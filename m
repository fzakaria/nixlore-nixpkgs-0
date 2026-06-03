From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:10:12 +0000
Message-ID: <521962.r4422277805@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#pullrequestreview-4422277805
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I really am not convinced with this (tho thanks for the work!)

The game does compile and the game "can" open. Users can interact with touchpad (or mouse, which I didn't try because I'm a touchpad only user for both Linux and MacOS) and show the replays and stuff, but I would not call this functional at all (did you try it?)

The keyboard event would not trigger anything, and both external tablet driver (thru OTD) and the builtin one does not register any movement or clicks

I tried messing with it for about 30min, tried to replace the iOS Info.plist with a real macOS Info.plist but that doesnt really help

Also, as I mentioned before, wherever you execute `osu!`, it creates a directory literally called `~` in cwd with only Discord rich presence json file in there

I am definitely not comfortable with this getting merged or maintaining this
