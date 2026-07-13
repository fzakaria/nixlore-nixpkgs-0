From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 13 Jul 2026 16:50:30 +0000
Message-ID: <490985.c4960417768@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4960417768
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely is only a suggestion. It's just a convenient way of defining mutually-exclusive options at type level (assertions are done there). So you don't have to define them yourself at all.

Actually I find it a bit hard to wrap my head around your truth table, so I'm not 100% sure the example from my last comment is correct. But I think in theory that whole matrix could be expressed by regrouping the possible option combinations into an attrTag (and its sub-options). Options which can go together go into the same tag. Some options may appear in multiple tags (e.g. extraFiles, if I understand it correctly).

But you're right that it might not be worth in this case - or it might not work at all.
