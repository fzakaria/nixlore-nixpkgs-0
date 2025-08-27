From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Wed, 27 Aug 2025 15:32:00 +0000
Message-ID: <436806.c3228695141@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3228695141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth 

> Upstream declaring it "done" doesn't really bother me, there are many packages like that. It's not really unmaintained as the author has pushed several commits since the "final" release. If I were packaging this I would use the latest commits and not the latest release.

Using the latest revision would be better then. I'd still consider opening a PR to upstream a desktop file since creating our own is not ideal. 

In any case, the licensing information for the game's assets should be clarified since the GPL licensing is meant for the game's code. If we can't determine a license that allows for redistribution then `unfree` has to be set.
