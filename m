From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Sun, 19 Jul 2026 23:16:06 +0000
Message-ID: <542047.c5017747963@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5017747963
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it built fine in hydra, but yes some of these are timing tests. In general I'd expect timing tests to be more likely to fail on hydra, given the compute contention. e.g. this build took 3 hours. https://hydra.nixos.org/build/337981621

Are you not using the cache and that's why you're building vector?
