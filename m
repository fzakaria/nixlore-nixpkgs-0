From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Wed, 13 Aug 2025 19:37:37 +0000
Message-ID: <427615.c3185323161@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3185323161
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@respiranto you're the best!  I noticed in the `diff` some things were removed, other than comments, and a few executable lines were added too.  But rebuild against version `0.53` seems to be functional, and run-time is happy, so I'm gonna trust ya ;-)

@dramforever I tried bumping the version locally to `0.54` but that led to `fetchurl` time-outs so, for now, I'm gonna keep the proposed version at `0.53` for folks to enjoy and report back on.  Please do let me know, when ya got a chance, if anything else need be done by me to get this PR into an acceptable state.
