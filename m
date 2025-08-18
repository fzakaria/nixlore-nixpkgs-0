From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Mon, 18 Aug 2025 14:47:30 +0000
Message-ID: <433057.c3197245568@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3197245568
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point the minimum features list is _effectively_ still just a minver

I mean.. we could just throw all builtins that we currently use in Nixpkgs in there for good measure. It won't make a practical difference, but:
- it would in theory allow linting via nixpkgs-vet based on that, so that we always keep the set of builtins in minfeatures up2date.
- it makes it clearer what the goal of this is.
- it would, in theory, allow entirely different implementations to be able to evaluate Nixpkgs - or be caught if they don't support all of that.
