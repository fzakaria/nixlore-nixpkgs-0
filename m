From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sat, 23 Aug 2025 22:56:25 +0000
Message-ID: <436020.r3148972795@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#pullrequestreview-3148972795
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> snapshot functionality from Git forges like cgit or github is basically a pre-compiled compressed tar ball

I do not think a snapshot from cgit has been pre-compiled.  Compared to the tarball from the mirror, there is no `.elc` files in the tarball.

Even if we choose to not use `fetchFromSavannah` which uses the snapshot functionality of cgit, we can still get vanilla source code using `fetchgit`.

> As for determinism issues, apparently the unchanged savannah package still flags a determinism problem (building with --check/--rebuild).

I also don't understand what this sentence means.  Please elaborate.
