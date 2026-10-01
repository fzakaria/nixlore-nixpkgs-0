From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Thu, 01 Oct 2026 23:55:07 +0000
Message-ID: <569160.c5942938480@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5942938480
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle, I suppose we could build something similar to the [RFC39 bot](https://github.com/NixOS/rfc39) - the one that invites *users* to the `nixpkgs-maintainers` team.

A privileged bot should be able to mark *teams* as children of `nixpkgs-maintainers` too; I'm not sure how we'd _trigger_ such a bot, but we don't need to get into those details yet.

Such a bot would only be worth the effort if we're regularly creating teams at a rate that org owners and team maintainers can't keep up with. _And_ someone has time and motivation. Otherwise, it's just another piece of infrastructure to develop and maintain.
