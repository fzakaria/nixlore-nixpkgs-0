From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Wed, 13 Aug 2025 20:23:21 +0000
Message-ID: <431146.r3117573787@nixpkgs.nixlore.dev>
In-Reply-To: <431146@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#pullrequestreview-3117573787
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We need this workflow on master, _before_ enabling the actual ruleset requirement in the repo settings. Even if we change our minds about using merge queues, this workflow can easily be removed later. Therefore I don't think this is blocked by agreeing to require merge queues.

The `needs` list can evolve over time, so starting initially with just `lint` seems reasonable. Same for the PR `needs` list; no changes for now seems reasonable.

Most discussion on this PR has been focused on how we will use merge queues going forward, so it shouldn't block merging this initial workflow now.

LGTM.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
