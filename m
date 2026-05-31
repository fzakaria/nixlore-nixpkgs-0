From: "r14c" <r14c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Sun, 31 May 2026 20:49:02 +0000
Message-ID: <444604.c4588046477@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#issuecomment-4588046477
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in a position to set standards, but what's the benefit of making this a breaking change? I think there are good ideas here, but everyone who is using encrypted config files now just has a broken setup.

> - reintroducing the configFile NixOS option
> - adding assertions to make sure it's mutually exclusive with config
> - extend the yggdrasil test to ensure we cover this and it won't regress
> - update the release notes to reflect these changes
> - use this escape hatch to set it to the path of your imperatively copied config file including secrets

While I'm not a huge fan of maintaining a sops template for my entire yggdrasil config, I can accept that as a trade for providing my own encrypted config file. I need this escape hatch to upgrade my systems to 26.05 so I'll hit you up @flokli when I get a min to look at this.
