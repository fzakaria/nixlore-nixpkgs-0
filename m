From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 09:43:24 +0000
Message-ID: <550137.c5265038615@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5265038615
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perlless is a thing. In fact, bashless already pulls in perlless profile:
https://github.com/NixOS/nixpkgs/blob/8d71130777301abd1e0426afef748bc157f87720/nixos/modules/profiles/bashless.nix#L6

So this is already half way to an interpreterless profile. But yes, we can't reasonably remove python from any useful system closure outside embedded stuff, so a full interpreterless profile may be asking too much.
