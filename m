From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 07:17:05 +0000
Message-ID: <511735.c5301114013@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5301114013
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asiantuntija, thank you! We can work together from here going forward if you don't mind closing the other PR.

Taking #511735 to 1.46.0 covering both halves, with your work folded in:

- CLI: I'll cherry-pick your commit (61c6e3c) with authorship preserved onto a fresh master base — that also clears the merge-conflict label.
- Desktop: please share your 1.46.0 diff against our current head (caniko:goose-cli-1.31.1 @ c147da6). Whatever's easiest — git diff/git format-patch attached to a comment, a gist, or a branch on your fork. I'll fold it into the init commit with Co-authored-by attribution.
- Maintainers: a reviewer asked for extra maintainers on goose-desktop. If you'd like to co-maintain, say the word and you're in the commit.

Once the combined branch is pushed I'll link it here — please close #552895 as superseded at that point.

Assisted by DeepSeek V4
