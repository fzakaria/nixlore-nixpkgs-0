From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kanidm: cleanup versions before 1.10 and improve release process
Date: Thu, 01 Oct 2026 21:03:57 +0000
Message-ID: <569150.c5940511179@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150#issuecomment-5940511179
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could make it simpler by removing the `permittedInsecurePackages` step. I'd probably add to the warning though that ignoring such will generate a large-ish build. 

I haven't benchmarked in a while, and the tests being disabled probably helps, but it used to take >16GB to build kanidm.
