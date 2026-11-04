From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: cite the merged upstream fix for the CUDA error patch
Date: Wed, 04 Nov 2026 21:14:13 +0000
Message-ID: <582875.c6642277363@nixpkgs.nixlore.dev>
In-Reply-To: <582875@nixpkgs.nixlore.dev>
References: <582875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582875#issuecomment-6642277363
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn upstream's change is a rework, not merging the patch. It doesn't apply cleanly. I was also unable to filter it so it would apply cleanly. The vendored copy is the smallest difference we can maintain unless we want to bump to a commit including the rework instead of sticking to a release.

If you find it's self-explanatory and there's no ambiguity that the patch should be removed when updating, I'm happy to close this!
