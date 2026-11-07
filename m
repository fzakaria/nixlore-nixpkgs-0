From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: Fix build on powerpc64-linux
Date: Sat, 07 Nov 2026 00:30:30 +0000
Message-ID: <579230.r5808867773@nixpkgs.nixlore.dev>
In-Reply-To: <579230@nixpkgs.nixlore.dev>
References: <579230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579230#pullrequestreview-5808867773
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Bootstrapping everything without a cache on 21yo hardware takes awhile. 🥴

with all the love and respect in the world, we don't know why you do this to yourself <3

anyway, this all looks good to me. we're a bit surprised the change to `rustc.nix` is needed, given that the upstream issue only mentions it failing in ui tests, which we don't run (though we should; it's yet another item on my todo list). but we don't think there's any harm in having it, and we'll get rid of it in a week anyway, so eh.

other than that, built a bunch of stuff on x86_64-linux and aarch64-darwin. we're not seeing any perverse interactions, nor do we have any reason to believe this would cause problems, so let's go for it.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
