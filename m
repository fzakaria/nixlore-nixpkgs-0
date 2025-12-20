From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 145.0.1 -> 146.0.1
Date: Sat, 20 Dec 2025 17:05:29 +0000
Message-ID: <471511.c3677963417@nixpkgs.nixlore.dev>
In-Reply-To: <471511@nixpkgs.nixlore.dev>
References: <471511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471511#issuecomment-3677963417
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for the future, note:
- `gh pr update-branch` creates a merge commit and is thus completely useless to get rid of merge commits
- `git push --force-with-lease --force-if-exists` to branches i didn't fetch yet doesn't work
- `git remote add <author> git@github.com:<author>/nixpkgs.git && git push <author> -f` does however work

Next time I'll know. Sorry for messing with your branch and breaking it temporarily. I thought it'd be faster to just do the rebase myself instead of waiting for yet another review round.
