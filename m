From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 01 Dec 2025 15:53:31 +0000
Message-ID: <446307.c3597333631@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3597333631
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry about the link, knew there was a reason i should have pinned the link at the commit. i had reorganized the repo breaking the link, but in doing so i had made the crowdsec config a module (among other stuff including a system change). the crowdsec module is used in the /nixosConfigurations/nerd0/system.nix which holds the system config itself. permalink at current state (as of comment): 
[system git dir](https://gitlab.com/Amethyst_Nightshade/nixos-flakes/-/tree/e166d802acf1a14e66fe28f506908e152d9f8b5d/nixosConfigurations/nerd0)
