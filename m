From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nebula: 1.10.3 -> 1.11.1
Date: Wed, 26 Aug 2026 20:56:27 +0000
Message-ID: <556602.c5431014642@nixpkgs.nixlore.dev>
In-Reply-To: <556602@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602#issuecomment-5431014642
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/slackhq/nebula/pull/1602/files#diff-77a25d6e5228e4b481bd3ebe277e3ef4d3110ff4b1ab5d35a8635c3d9066c655R124 removes the ping test and replaces it with using `ncat` to send UDP to port 4000, which I gather still has the same effect of allowing responses that the firewall forbids. If we can continue to verify that behavior with `ncat` we should just switch the test to use that; otherwise, that ping should just be deleted like upstream did in their test.
