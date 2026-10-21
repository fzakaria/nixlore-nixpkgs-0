From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 2.5.3 -> 2.5.4
Date: Wed, 21 Oct 2026 01:32:35 +0000
Message-ID: <576626.c6305792580@nixpkgs.nixlore.dev>
In-Reply-To: <576626@nixpkgs.nixlore.dev>
References: <576626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576626#issuecomment-6305792580
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a couple basic builds, merging to get these pushed out. 

Looks like hex can also use `HEX_CACERTS_PATH` at runtime, but I'll have to think through how we could leverage that.

We could also maybe consider replacing the upstream ones from our own cacert package, but also for later.
