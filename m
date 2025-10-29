From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 08:03:06 +0000
Message-ID: <456583.c3460271358@nixpkgs.nixlore.dev>
In-Reply-To: <456583@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#issuecomment-3460271358
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and another more thing (non-blocking, not specific to Nixpkgs, only for your own convenience)

When submitting patches via pull requests, never commit to your fork's `master` or any branches that exist upstream, branch out instead (will be referred to as `feature` further on).
- The sole purpose of your fork's `master` is to be synced with upstream with `git pull upstream` (arbitrary name, you decide how to name remotes), which, if you didn't commit to it, is supposed to go smoothly.
- If you need fresher `master` commits in your branch, don't merge `master` into `feature`, rebase `feature` onto fresher `master` instead, so that the branch is clean and easy to introspect. This is already more convenient (and idiomatic) than `git rebase upstream/master master` (rebase `master` onto `origin/master`).

Don't close this PR, it still can be accepted as is, remember it for the future.
