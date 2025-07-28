From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 28 Jul 2025 19:40:21 +0000
Message-ID: <427615.c3129046439@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3129046439
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sed scripts have unclear license. Shipping it in Nixpkgs would amount to relicensing it to MIT. We should ask the AUR author about it.

Smart!  I figured the "Package Details" → "Licenses" value was _the_ project's license, but also get how even though it's a copy-left license it could technically apply to the package being distributed only.

Consider it [asked](https://aur.archlinux.org/packages/dict-gcide#comment-1034016) :-)
And I got notifications turned-on, so if/when the team answers I'll be sure to 

> In general, a `fooPhase` needs `runPhase preFoo` at the start and `runPhase postFoo` at the end. This is a limitation in the current phase framework of Nixpkgs, but it is what it is.

:thinking: I'm not sure if this is something I need to take action on, because I moved stuff to the `prePatch` phase as requested, but if it be more of a keep it in mind for any future packaging then I certainly will.  And am grateful regardless!

> No `...` here please. Again, check how it's done on similar packages.

Ooof, okay that's a bit embarrassing :facepalm:
Here I thought I read the ellipsis was needed to prevent errors of too many args, but nope!  And re-looking at neighboring packages I should've been smorter

Latest force push will have that removed as well as missing semicolons at the `checkPhase` added.  Please do let me know if there's anything else I gotta tackle while with await an answer from AUR maintainers!
