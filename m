From: "sweiglbosker" <sweiglbosker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.liquid-fixpoint_0_9_6_3_5: unbreak
Date: Wed, 01 Apr 2026 11:05:51 +0000
Message-ID: <505465.c4169281447@nixpkgs.nixlore.dev>
In-Reply-To: <505465@nixpkgs.nixlore.dev>
References: <505465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505465#issuecomment-4169281447
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we actually want that change. It does create more maintenance effort, because we need to change the version number here manually every time we bump hackage and there was a new version of that package. At the same time, a pinned version can only be used downstream manually in an override - and at that time, it's easy to add the `dontCheck` at the same time.
> 
> In general the same thing applies to many packages, where we have some more versioned attributes available - they never inherit the changes we made for the default version. And I think we almost never make these changes for the versioned attributes that way.

Ah- thats a good point.
