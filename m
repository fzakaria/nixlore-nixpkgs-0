From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.rebar3Relx: fix env in case the calling package has env vars
Date: Sat, 28 Feb 2026 13:57:03 +0000
Message-ID: <495168.c3977201804@nixpkgs.nixlore.dev>
In-Reply-To: <495168@nixpkgs.nixlore.dev>
References: <495168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495168#issuecomment-3977201804
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call out. Looks like I missed env in a couple builder refactors so I'll open another to fix them.
