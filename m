From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: 3.2.24 -> 3.2.26; sdl2-compat: 2.32.56 -> 2.32.58
Date: Tue, 11 Nov 2025 14:13:38 +0000
Message-ID: <457099.c3517117420@nixpkgs.nixlore.dev>
In-Reply-To: <457099@nixpkgs.nixlore.dev>
References: <457099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457099#issuecomment-3517117420
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointed out to me in https://github.com/pygame-community/pygame-ce/pull/3639#issuecomment-3516543322 that one of the changes causing the pygame test breakage was reverted in `sdl2-compat` due to breaking Dwarf Fortress (https://github.com/libsdl-org/sdl2-compat/issues/542). I've checked and the game is indeed broken on `staging-next`. Other packages may also be affected so perhaps we should add the reverting patch to avoid breakage. What do you think?
