From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Wed, 06 May 2026 11:01:16 +0000
Message-ID: <512623.c4387327319@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4387327319
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved pomerium separately; it no longer relies on this package (and so should probably be removed from passthru.tests, which I forgot to do).

That said - it was the only reason I packaged this in the first place, so we might want to just drop `envoy` until its possible to make it more maintainable. Let's look at that after branchoff, though.
