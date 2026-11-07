From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 12:45:22 +0000
Message-ID: <583977.c6707111434@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6707111434
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear, this is not _necessary_ and it is fine to not do it.

Noted (...and for changes that rebuild Emacs it _usually_ won't matter, since I doubt there's much in its build-time closure that's both slow to rebuild relative to Emacs itself and not low-level enough it'd go through staging...), but I should just default to what CONTRIBUTING.md says (...although I'd base on upstream/nixpkgs-unstable instead of jumping through the extra hoops the documentation recommend: as far as I know that branch gets updated close enough to the channel updating it should suffice).
