From: "BCVerdouw" <BCVerdouw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Multiplayer games fail to host or join
Date: Fri, 27 Feb 2026 14:09:26 +0000
Message-ID: <493371.c3973155073@nixpkgs.nixlore.dev>
In-Reply-To: <493371@nixpkgs.nixlore.dev>
References: <493371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493371#issuecomment-3973155073
X-GitHub-Login: BCVerdouw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a solution for the problem on my end, @Mrcoolawesome I do hope that this solution would also work for your friend.

For me the fix was to remove the line `boot.kernelParams = [ "ipv6.disable=1" ];` from my configuration, thereby re-enabling IPv6, the literal only networking tweak I had not yet attempted when opening this issue.
