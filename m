From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: fix shellcheck error in pre-start script
Date: Wed, 03 Jun 2026 20:20:59 +0000
Message-ID: <526430.c4616385322@nixpkgs.nixlore.dev>
In-Reply-To: <526430@nixpkgs.nixlore.dev>
References: <526430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526430#issuecomment-4616385322
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't really address the shellcheck's complaint, just paves over it with a level of indirection.
> 
> I would rather we use this in a nix `if` instead of a bash `if`. As a bonus, seems like it will help to get rid of `yaml-merge` from the closure when it's not needed.

True. I did as suggested and split the two branches with a nix level `if`.
