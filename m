From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Mon, 21 Jul 2025 09:16:58 +0000
Message-ID: <427050.c3095854490@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3095854490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great, but also unexpected.
There's no indication that this file doubles as an example in the documentation, and often we commit some "crimes" in tests, like hardcoding bad credentials or dubious performance improvements at the cost of durability or availability.

> no point to have a shadow NixOS.

Is the plan to upstream this whole idea of tested example configs?
We could merge this as a step towards that, but it's not a solution yet.
