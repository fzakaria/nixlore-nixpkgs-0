From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 12:37:44 +0000
Message-ID: <437310.c3228037877@nixpkgs.nixlore.dev>
In-Reply-To: <437310@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#issuecomment-3228037877
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine so far with `DynamicUser`. I haven't tried to override the `services.crowdsec.hub.branch`, but it didn't crash (meaning that the default of `master` works).

I did see a few minor issues, so I'll try to point them out as a review.
