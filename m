From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 20:19:07 +0000
Message-ID: <433437.c3185588468@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3185588468
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Ideally such update scripts would be using `treefmt` from the nixpkgs shell, but that's a wider issue than a simple revert)

Ah.. *that* was the change we made about update scripts. So in fact, we should **not** keep `nixfmt` in these shebangs, but also not `nixfmt-rfc-style`. We should remove either, similar to https://github.com/NixOS/nixpkgs/pull/425068/commits/b68cc636d3d150925699486e3122a1d8da4e4984.
