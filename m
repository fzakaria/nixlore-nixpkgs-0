From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Sun, 14 Jun 2026 11:58:22 +0000
Message-ID: <523016.c4701671128@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4701671128
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding  `networking.useNetworkd = true;`?  

But I think trying to support this "half-inbetween situation" is likely to be challenging. The solution is likely to have things like setting "localAddress" set automatically set more networking config to restore the old behavior.
