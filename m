From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Tue, 30 Sep 2025 16:37:08 +0000
Message-ID: <447514.c3352989347@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352989347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you proposing there would be `@NixOS/helsinki-systems` group?
> I would feel quite odd having them have `@NixOS` groups associated with them.

Yeah that would be the idea. And indeed a company team is also part of the motivation for this, because we want to maintain some packages for Tweag with the above-mentioned problems resolved.

I can't see any technical alternatives unfortunately, but I'm happy to make it more socially acceptable, e.g. by using `@NixOS/external-organisations/*`.

Or here's another pitch: Only companies that are sponsors (therefore with SC approval) can have such a handle, and then it would be `@NixOS/sponsors/*`. This could be added as a perk to the [new general sponsorship tiers](https://nixos.org/sponsorship/) (which are a bit lacking anyways).
