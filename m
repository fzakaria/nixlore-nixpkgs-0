From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Mon, 10 Nov 2025 15:44:47 +0000
Message-ID: <460374.c3512501407@nixpkgs.nixlore.dev>
In-Reply-To: <460374@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#issuecomment-3512501407
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another (non-blocking, not specific to Nixpkgs, only for your own convenience)

When submitting patches via pull requests, never commit to your fork's `master` or any branches that exist upstream, branch out instead (will be referred to as `feature` further on).
- The sole purpose of your fork's `master` is to be synced with upstream with `git pull upstream` (arbitrary name, you decide how to name remotes), which, if you didn't commit to it, is supposed to go smoothly.
- If you need fresher `master` commits in your branch, don't merge `master` into `feature`, rebase `feature` onto fresher `master` instead, so that the branch is clean and easy to introspect. This is already more convenient (and idiomatic) than `git rebase upstream/master master` (rebase `master` onto `origin/master`).

Don't close this PR, it still can be accepted as is, remember it for the future.
