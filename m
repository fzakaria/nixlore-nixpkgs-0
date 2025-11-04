From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.spandsp on staging-next
Date: Tue, 04 Nov 2025 14:13:13 +0000
Message-ID: <458398.c3486215786@nixpkgs.nixlore.dev>
In-Reply-To: <458398@nixpkgs.nixlore.dev>
References: <458398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458398#issuecomment-3486215786
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, i can reproduce the build failure on current `staging-next`:
https://gist.github.com/LordGrimmauld/9319a412502894d8461d5c1393277e83
(admittedly i have some overlays in the dependencies coming before spandsp - building without those now just to double-check)
