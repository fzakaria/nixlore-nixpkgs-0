From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Tue, 24 Nov 2026 21:08:43 +0000
Message-ID: <588995.c7144535975@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#issuecomment-7144535975
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also *really* consider dropping our reliance on these. SDL_gfx (the SDL 1.2 branch) got a new slop fork maintainer at https://github.com/ferzkopp/SDL_gfx/commits/master/ (same guy as SDL2_gfx) and i am very skeptical. I got a working build recipe, we can do that, but i see this package as a ticking time bomb even with that.
