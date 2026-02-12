From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl: fix darwin build
Date: Thu, 12 Feb 2026 01:51:54 +0000
Message-ID: <486759.c3888221069@nixpkgs.nixlore.dev>
In-Reply-To: <486759@nixpkgs.nixlore.dev>
References: <486759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486759#issuecomment-3888221069
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor late, but: as far as I'm aware, the only things required for the job to enter the queue are
* the "No PR failures" job must be green. (That job, in turn, requires all of the "PR / *" jobs other than "Bot" to succeed).
* no merge conflicts[^1]

As you have seen, there is no approval requirement.

[^1]: This is actually not a given: a merge conflict can occur in the time between auto-merge being enabled and the PR otherwise being ready for merge.
