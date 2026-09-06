From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple issues in Ceph<20.2.4
Date: Sun, 06 Sep 2026 15:22:53 +0000
Message-ID: <560235.c5560205413@nixpkgs.nixlore.dev>
In-Reply-To: <560235@nixpkgs.nixlore.dev>
References: <560235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5560205413
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original PR fixing this (#554686) has been sorta stuck in review-limbo for a bit.
I just opened a PR containing my proposed changes (#560576) to the PR to hopefully move things forward at the expense of having two open PRs (I don't particularly care which one gets merged, we can always integrate changes to the tests later).
We could, if we wanted to, merge the first two commits from either of the linked PRs right away to provide 20.2.4 to our users, and worry about fixing the tests later.

However as mentioned in #560576 there are currently [build failures (reproducible on h.n.o)](https://hydra.nixos.org/build/344131817) for *nixos-unstable* which requires #560020 to be merged for the builds to actually succeed.
