From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.109.1 -> 0.110.0
Date: Thu, 22 Jan 2026 11:03:08 +0000
Message-ID: <481226.c3783800989@nixpkgs.nixlore.dev>
In-Reply-To: <481226@nixpkgs.nixlore.dev>
References: <481226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481226#issuecomment-3783800989
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with how a decision is made in this repo but I'd +1 for moving.

after a quick chat on discord (thanks to the ever helpful NobbZ) it seems to deprecate the `pkgs/shells` dir at all requires patience until some process reaches a stage where a treewide move of packages might happen. But since `nushell` suffers from lagging on updates we could use the opportunity of this version bump to move it now.
I could open a PR for this unless any of the package maintainers desires to do this themselves.

Edit: just found this PR ~~taking care of~~ which proposes a different approach for the plugins: https://github.com/NixOS/nixpkgs/pull/482543, but it would not be compatible with bot-handled merges off the bat, so I guess it is more of a long run solution when the bot gains more abilities.
