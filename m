From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Tue, 29 Sep 2026 21:55:18 +0000
Message-ID: <565687.c5899757182@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5899757182
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, I do question its usefulness because it has never built correctly and no one has complained so far.

There is a PR from 2019 fixing the darwin build, but I assume that was for x86_64-darwin: #59278

I'm not familiar with the *BSD ecosystems, so as long as it's building correctly or the platforms are properly restricted, I'd say it's reasonable. Is anyone more familiar with these packages who could give some input?

We have hundreds of packages that have been failing continuously for years on darwin, which is more expensive to build:

- https://github.com/NixOS/nixpkgs/pull/566570
- https://github.com/NixOS/nixpkgs/pull/566517
- https://github.com/NixOS/nixpkgs/pull/563737
- https://github.com/NixOS/nixpkgs/pull/563346
- https://github.com/NixOS/nixpkgs/pull/458861
- https://github.com/NixOS/nixpkgs/pull/563314
- https://github.com/NixOS/nixpkgs/pull/458798
- https://github.com/NixOS/nixpkgs/pull/563295

So all things considered, if there is a use case for this, why not?
