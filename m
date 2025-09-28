From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 19:01:08 +0000
Message-ID: <446307.c3344106343@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344106343
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > People who use impermanence might appreciate DynamicUser being disabled (see [nix-community/impermanence#254](https://github.com/nix-community/impermanence/issues/254)).
> 
> Hm... should I add an option where the user can enable/disable it or should I just remove the `DynamicUser` option? There was a discussion about the `DynamicUser` which you can read here [#426875 (comment)](https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218159097).

Hmm, I admit that I wasn't aware of this context. I have just been disabling anywhere it bothered me. I'd like some other people to way in on this. The impermanence issue is a bug and will hopefully be fixed sometime in the future, so that shouldn't be the only reason to forgo `DynamicUser`
