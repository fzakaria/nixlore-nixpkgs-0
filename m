From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: warp-terminal re-package from source code
Date: Sat, 27 Jun 2026 16:57:44 +0000
Message-ID: <536050.c4819406633@nixpkgs.nixlore.dev>
In-Reply-To: <536050@nixpkgs.nixlore.dev>
References: <536050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536050#issuecomment-4819406633
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I am not sure about Darwin yet

Darwin has some complications, https://github.com/NixOS/nixpkgs/issues/515098#issuecomment-4443317496

I've packaged `warp-terminal` not long after their OSS release, I just haven't had time to properly test the drv, so it has stayed dormant at: https://github.com/FlameFlag/nixpkgs/commit/2513f207938e5805b828ba8443b6fcf7f51fd6c4

EDIT: 

> Does it mean that bringing the same experience directly to nixpkgs is not exactly necessary?

No, there is no reason _**not to**_ add warp terminal to nixpkgs, there just isn't anyone who is up for it atm. I'm short on time, so I can't really devote myself to it, but if anyone else wants to, they are free to do so and use my Nix code if they wished to
