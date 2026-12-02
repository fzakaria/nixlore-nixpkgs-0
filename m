From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option to isolate game audio for game recording
Date: Wed, 02 Dec 2026 16:23:49 +0000
Message-ID: <596655.c7351882477@nixpkgs.nixlore.dev>
In-Reply-To: <596655@nixpkgs.nixlore.dev>
References: <596655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596655#issuecomment-7351882477
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of whether this goes into the steam module, there are some choices that I would like feedback on:
- steam-game-audio is a fork of [steam-wire](https://github.com/widowan/steam-wire) that adds some great features. However, it has some caveats:
  - Co-authored by AI (vibe-coded?)
  - Wider range of matched software means fewer false negatives but potentially more false positives
  - More code means more can go wrong, and it's hard to test
  
  I think the pros outweigh the cons. What do you think?
- This only works under PipeWire, so I added an assertion. Would a warning be preferable?
- I realize the `extraBinaries` option description is pretty lengthy, so let me know if you would prefer it trimmed.

P.S. Hello again steam module maintainers! much love :>
