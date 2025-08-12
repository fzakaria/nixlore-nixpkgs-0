From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 14:49:28 +0000
Message-ID: <433057.c3179682513@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179682513
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that what we’re currently saying is that we do _want_ to fully support everything that is compatible with Nix 2.18 or later versions, which I believe is the correct stance for us to have at this point

I think that's what I intend to change. My intent is to explicitly say "we do *not even want* to fully support Nix 2.18".

I see no value in it. Updating an older install in one step instead of multiple.. seems not convincing enough for me. Not convincing enough for me to have to *guarantee* it. Chances that it will work are extremely high anyway, because we are testing both Lix and Nix now. The combination of both gives us a reasonable verification for the fork point as well - mistakes, unintended or intended changes would have to happen across two different codebases.

Saying "we *want* this to be supported", but not doing anything for it seems pointless to me. I think it's enough to test all Lix / Nix versions for Eval like we currently do. And once we commit to **not** testing Nix 2.18 explicitly, we are also saying, that we don't want to *fully* support it.
