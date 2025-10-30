From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Thu, 30 Oct 2025 00:19:14 +0000
Message-ID: <449939.c3465470799@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3465470799
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're technically correct. I'm just ... cautious. If it's not a bug in the kernel, but in the way nix builds it, it might show up with 6.18 again, possible some overrides for 6.17 nobody cloned for 6.18 yet. 

Currently I can't even tell if it looks like a kernel bug due to it not showing up in 6.18-rc... it confuses me, and I don't like that :D

I'd love to bisect this, but where to start? On kernel.org or in this repo?

And when is 6.18 due?
