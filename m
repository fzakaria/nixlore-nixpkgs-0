From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Thu, 22 Jan 2026 12:43:14 +0000
Message-ID: <479442.c3784200372@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3784200372
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * There should only be one implementation. If we're switching to Go or Rust or whatever, we should not retain any others.

Okay, so you are against preventing downstream breakage by having a grace period in which people can report problems? I don’t think this is a good plan tbh.

fwiw this is one of my major gripes with NixOS as it stands, lots of “rearchitecting” that breaks downstream without any migration periods apart from “someone reviewed it very closely and it worked on their machine”.


> * When I first looked at this PR, I saw numerous issues in the Go code that I was going to leave a review about

Cool, please do. I’d be interested in them. Were they pointing to bugs, inconsistencies?

> Each of these is its own significantly larger task though.

This is another major gripe I have with nixpkgs, obvious improvements are not done for long stretches of time because people have big plans for redesigns that might or might not happen, meanwhile every single nixos-rebuild takes 5 seconds more than it needs to because the straightforward fix was never reviewed and merged.

Sorry if I come off as a little salty, most people here do this in their free time after all, but I think the base criticism is valid.
