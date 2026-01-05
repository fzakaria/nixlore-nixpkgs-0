From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Mon, 05 Jan 2026 07:26:00 +0000
Message-ID: <476922.c3709236507@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#issuecomment-3709236507
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I thought I tested them. I don't think this is going to work though.

First, the linkfarm derivation name should be at least shoko-plugins, since plugins is pretty ambiguous.

Also, what plugin did you test with? Looking at the  LuaRenamer release, they want you to place a whole directory inside plugins, not just aibrary file. Maybe it would be best to make the plugins option a list of paths for flexibility, and simply pass those to linkFarm.
