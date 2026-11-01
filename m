From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress-packages: move to by-name
Date: Sun, 01 Nov 2026 11:48:22 +0000
Message-ID: <581704.c6557518866@nixpkgs.nixlore.dev>
In-Reply-To: <581704@nixpkgs.nixlore.dev>
References: <581704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581704#issuecomment-6557518866
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What modernization are you looking at?

Thank you for the super quick review!

I included that message mostly to avoid unrelated nits, since my main goal right now is just to move all the remaining games in pkgs/games to by-name. I do plan to take a closer look at each package and modernize them as needed, though.

dwarf-fortress seems to be in good shape, but some of the others still use sha256 instead of hash and have a bunch of other legacy patterns.
