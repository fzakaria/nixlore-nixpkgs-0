From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Sat, 29 Aug 2026 06:57:25 +0000
Message-ID: <556984.c5460934357@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#issuecomment-5460934357
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, I drop the `useCumulation` and let `__functor` use the current, intermediate core configuration.

I don't have an idea why such thing like `useCumulation` would bring some overhead even when it is `false` for most build helpers?
