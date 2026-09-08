From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.52.0 -> 0.53.0
Date: Tue, 08 Sep 2026 17:06:09 +0000
Message-ID: <561295.c5588918527@nixpkgs.nixlore.dev>
In-Reply-To: <561295@nixpkgs.nixlore.dev>
References: <561295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561295#issuecomment-5588918527
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already tested this (loading via `emacs -Q --batch --eval "(require 'ghostel)" --eval "(require 'ghostel-module)"`, loads fine on `0.53.0`; also confirmed `(ghostel--module-version)` returns `0.53.0` at runtime). forgot to tick the box, idk if that counts as sufficient amount of testing and i won't be opening any more emacs-related prs after this.
