From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extract xiso init
Date: Sat, 28 Mar 2026 20:51:31 +0000
Message-ID: <504292.c4148792307@nixpkgs.nixlore.dev>
In-Reply-To: <504292@nixpkgs.nixlore.dev>
References: <504292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504292#issuecomment-4148792307
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

best practices are relative, and i'm suggesting local ones

anyway, by keeping the branch linear i mean do not merge master into it. every commit in your branch must be a single change that's easy to review per-commit. if you need fresher master, just rebase your branch onto master, not the other way round

and

> Keep only one commit for each part of the PR (maintainer entry and package addition)

is already straightforward enough: one `maintainers: add WhoeverYouAre` and one `extract-xiso: init at Version` (see the contributing docs)

both can be achieved in interactive rebase (`git rebase -i BaseBranch`, see Git docs/tutorials on how that works, although the tips in the editor buffer are already verbose enough)

(and i hope i'll have enough energy for this PR tomorrow, as i started burning out more quickly recently)
