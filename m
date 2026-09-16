From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.21.2 -> 19.0.1, use finalAttrs
Date: Wed, 16 Sep 2026 17:15:47 +0000
Message-ID: <563527.c5701552033@nixpkgs.nixlore.dev>
In-Reply-To: <563527@nixpkgs.nixlore.dev>
References: <563527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563527#issuecomment-5701552033
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (A little offtopic: how do you build for all architectures at once?)
>
> If you have [remote builders](https://nix.dev/manual/nix/2.25/advanced-topics/distributed-builds) of those arches configured you can use the --systems flag to space-separate multiple arches in nixpkgs-review!

I would also recommend something like https://github.com/Defelo/nixpkgs-review-gha
