From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stackage LTS 24.15: One of your hackage packages fails to build!
Date: Mon, 03 Nov 2025 08:08:20 +0000
Message-ID: <453312.c3479341783@nixpkgs.nixlore.dev>
In-Reply-To: <453312@nixpkgs.nixlore.dev>
References: <453312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453312#issuecomment-3479341783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tamarin-prover has recently been marked broken.

We have now merged into staging-next. echidna and proto3-suite will need to be fixed there - or will be marked as broken instead.

> Prompted a new release of proto3-wire, lets see on our next hackage bump if the old release of proto3-suite works with it

Please look into fixing this manually on staging-next. It's not 100% sure that our next hackage bump will make it into 25.11 at all.
