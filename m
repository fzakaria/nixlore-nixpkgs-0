From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed-output derivations with runtime dependencies
Date: Wed, 07 Jan 2026 13:14:12 +0000
Message-ID: <477566.c3718814277@nixpkgs.nixlore.dev>
In-Reply-To: <477566@nixpkgs.nixlore.dev>
References: <477566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477566#issuecomment-3718814277
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A third case would be hypothetical: some sort of lock format or something that's designed around the Nix store. Not even flakes does this though.

The scenarios 1 and 2 seem complete to me. Disallowing or discarding references is the right thing to do.

Work is ongoing to integrate FOD checking into Hydra, so finding any breakage should become easier soon-ish.
See [Relevant STF update on discourse](https://discourse.nixos.org/t/transforming-global-software-distribution-with-nixpkgs/64989/19#p-223029-alternative-plan-requested-extension-of-timeline-4)

@Ericson2314 does it have a tracking issue?
