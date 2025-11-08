From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: 3.2.24 -> 3.2.26; sdl2-compat: 2.32.56 -> 2.32.58
Date: Sat, 08 Nov 2025 18:32:56 +0000
Message-ID: <457099.c3506785095@nixpkgs.nixlore.dev>
In-Reply-To: <457099@nixpkgs.nixlore.dev>
References: <457099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457099#issuecomment-3506785095
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This regressed `python3Packages.pygame` on `staging-next`, not sure how to fix yet.
> 
> 3 out of 4 test failures are fixed by [pygame/pygame#4651](https://github.com/pygame/pygame/pull/4651). The last one is more tricky, I've opened an issue [pygame-community/pygame-ce#3638](https://github.com/pygame-community/pygame-ce/issues/3638) to get help. All of them seem to be issues with pygame and not `sdl2-compat` itself.

wait, did you intend to open one PR in pygame and the issue in pygame-ce ?
