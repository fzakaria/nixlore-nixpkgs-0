From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.llm: 0.35 -> 0.37.1, plugin updates, and 15 new plugins
Date: Wed, 11 Nov 2026 23:02:04 +0000
Message-ID: <586490.c6809199218@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490#issuecomment-6809199218
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there might be room for a general purpose solution.

No argument! Such a solution should go into the common update script infrastructure in Nixpkgs, so that everyone who runs maintainers/scripts/update.nix (not just the bot) gets the benefit of it, and so that package maintainers can control or opt out of it as they see fit. (Could also be added to `nix-update`, which is called by the update script Python packages use by default, but that's a Mic92 joint, not the community per se.) The less the bot does that is unique to it, the better.
