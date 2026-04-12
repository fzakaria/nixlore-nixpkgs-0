From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pandoc_3.7.0.2_=E2=86=92_3.11?=
Date: Sun, 12 Apr 2026 07:15:36 +0000
Message-ID: <461018.c4230977650@nixpkgs.nixlore.dev>
In-Reply-To: <461018@nixpkgs.nixlore.dev>
References: <461018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461018#issuecomment-4230977650
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, nixos unstable is the branch where we prepare the stable releases. We can't just magically switch to a different ghc+snapshot on branch-off. So the argument unstable ~ nightly is kinda moot.

There are two reasons: 

1. Normally at the beginning of a stackage cycle, nightly contains quite few packages and a lot of non-stackage packages might still be incompatible with the coupled ghc+libs. So, it gives less quality at higher effort.

2. Switching to a newer stackage snapshot is a lot of effort which always rests on very few shoulders so we tend to wait until we must.

That being said, as discussed here, switching a bit earlier would generally be a good idea and we'd like to.
