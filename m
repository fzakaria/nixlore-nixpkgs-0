From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 22:32:21 +0000
Message-ID: <434139.c3193943224@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193943224
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree on all the others, but:

> and `driversi686Linux.amdvlk` looks like you just ran out of memory?

I don't think I did. I ran it twice to try the failed builds again, same problem.

Pasted the full log here: https://logpaste.com/wSAJo0YX - there's certainly some errors in there somewhere.

Edit: Building it twice right now, once from master with `--check` and once from this PR. Still have > 60 GB of memory available, so that's certainly not the issue. The master build is already past the point where the other build failed, so this seems like a regression.
