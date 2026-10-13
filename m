From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 13 Oct 2026 06:48:24 +0000
Message-ID: <571580.c6139972826@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#issuecomment-6139972826
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I would argue that setting `osxkeychain` was a hack a decade ago and is still a hack we supporting to avoid any regressions. 

IMO the correct way to fix this would be to have Darwin systems always install Apple's CLI tools before installing & running nix. That way the Darwin default configs for git would be pulled in and set `osxkeychain` and other Apple default. But this doesn't seem to be a norm in nix so I chose not to go down this route. 

> 26.11 has been branched of

when does this happen? I assumed the code freeze was when this could be merged into `unstable` without affecting 26.11.

from my understanding 27.05 comes out May 2027. does this mean we will have to wait 6 months to be able to get this out into `unstable`?
