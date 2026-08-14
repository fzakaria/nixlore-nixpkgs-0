From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: fix cross compilation
Date: Fri, 14 Aug 2026 20:04:55 +0000
Message-ID: <552574.c5297654268@nixpkgs.nixlore.dev>
In-Reply-To: <552574@nixpkgs.nixlore.dev>
References: <552574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552574#issuecomment-5297654268
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i retargeted to staging so that we can save the machines an hour of compute at the expense of 3 weeks delay to every dev. feel free to retarget to master if you also think this is a stupid tradeoff to be making.

I think `staging-nixos` would be faster than `staging` (not sure). Maybe retarget to that?

Also I have a suspicion that with ca-derivations that would be just one rebuild instead. But oh well.
