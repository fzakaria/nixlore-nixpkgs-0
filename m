From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 02 May 2026 21:43:25 +0000
Message-ID: <506184.c4364784445@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4364784445
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to need a full nixpkgs-review, and probably build some of the nixos tests for elixir apps in tree. Furthermore I’m not comfortable merging this until at least after branch off for 26.05, to avoid unexpected consequences. I’d also be worried that this will leave a bunch of extra artifacts in the output.
