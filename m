From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Thu, 15 Jan 2026 23:31:07 +0000
Message-ID: <473846.c3757370880@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3757370880
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did check for each fetcher, that deleting the hash and letting nix build propose a new one, did not change the hash. The only exception was with fetchFromSourceHut, as explained in a prior comment, and which was addressed.

And, I reviewed the entire diff manually after each rebase.

That and @DieracDelta 's script give me good confidence that nothing will get any more broken than it already is.

Also we now have a list of failing packages to work on!
