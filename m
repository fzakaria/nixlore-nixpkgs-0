From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Fri, 15 Aug 2025 22:09:39 +0000
Message-ID: <429237.c3192873959@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3192873959
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't xcb force x11 rendering? Not ideal, a real fix would be better. The coin [issue](https://github.com/coin3d/coin/issues/548) was closed, the freecad [issue](https://github.com/FreeCAD/FreeCAD/issues/22695) is still open, which no reliable confirmation regarding the state of coin 4.0.5. Supposedly it should just work now, but evidently that is not the case.
