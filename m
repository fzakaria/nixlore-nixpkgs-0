From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Sat, 31 Oct 2026 23:14:59 +0000
Message-ID: <569968.c6550450347@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6550450347
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the recent 12.x.x versions got rid of the mandatory JS build it seems. (See https://github.com/pnpm/pnpm/commit/20ec9feaeef70d1af77de928ec4dffdc8ff053e8) But sadly the payment for that was a breaking change to the package index format in 12.15.0.

This POS (piece of software ofc!) is getting more and more annoying by the day. It won't take long until we have to give up on fetchPnpmDeps :/

Who knows, maybe my #531657 will help?
