From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 25 Jan 2026 13:55:57 +0000
Message-ID: <456481.c3796699440@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3796699440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Thanks for the review and pointers! I knew how code could be run locally, though was originally set on testing it in a real repo (like I've done before on CI changes). However it turns out this isn't easily possible anymore due to the merge queue and maintainer maps.

Anyways, I now just tested the code locally to cover as many paths as possible. In particular I used https://github.com/NixOS/nixpkgs/pull/471082 to test the "PR reviews on behalf of a team" thing. I fixed some minor problems while doing so, and refactored the code a bit for clarity.

I'm 95% confident this is going to work in practice now and am ready to do follow-ups if it doesn't. @MattSturgeon want to take another look or give an approve/merge? :D
