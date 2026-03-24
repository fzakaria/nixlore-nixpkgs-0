From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.7.1 -> 9.8.0
Date: Tue, 24 Mar 2026 08:08:23 +0000
Message-ID: <498606.c4116185813@nixpkgs.nixlore.dev>
In-Reply-To: <498606@nixpkgs.nixlore.dev>
References: <498606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498606#issuecomment-4116185813
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we merge anyway? This is the unstable branch after all.

I'm torn on this. In one hand, it'll allow us to move forward.

On the other hand, this version seems to be a pretty big change (in unit tests), and it will take some time for those projects to adapt. Yes unstable can be broken, but it should be a temporary state before a fix imo. Here it can take weeks. 

I'd still wait a bit (actively, by raising issues upstream).

Other possibilities:

- disable failing tests, because apparently it's only tests that are broken
- maintain a proj 9.7 in nixpkgs (last resort imo, and not for tests).

Maybe just disabling failing tests would be the best way to move forward in order not to completely block unstable users.
