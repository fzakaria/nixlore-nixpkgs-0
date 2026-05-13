From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beets-alternatives: 0.14.0 -> 0.14.1
Date: Wed, 13 May 2026 06:01:55 +0000
Message-ID: <509360.c4437834683@nixpkgs.nixlore.dev>
In-Reply-To: <509360@nixpkgs.nixlore.dev>
References: <509360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509360#issuecomment-4437834683
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand why the nixpkgs-review fails like this (the patch that can not be applied).  

- The patch mentioned in the review log is /nix/store/0zxddbx7ahy3h0grv808350cyzd8maq8-8b75974636897aabcf2ca75fb0987f7beb68f50f.patch
- That same patch is part of a merged upstream PR: https://github.com/geigerzaehler/beets-alternatives/pull/213/changes
- that upstream fix is included in version 0.14.1
- the patch was removed in nixpkgs in 25c349fc68bb29e343e4a2867a0d5b4545959861
- `git merge-base --is-ancestor 25c349fc68bb29e343e4a2867a0d5b4545959861 auto-update/python3Packages.beets-alternatives` returns true so the patch seems to be removed here too
