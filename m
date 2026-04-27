From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider auditing pushes to PR branches in CI
Date: Mon, 27 Apr 2026 01:58:30 +0000
Message-ID: <513833.c4323700471@nixpkgs.nixlore.dev>
In-Reply-To: <513833@nixpkgs.nixlore.dev>
References: <513833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513833#issuecomment-4323700471
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could do it as part of the merge queue jobs, and https://github.com/NixOS/nixpkgs/issues/513826, but then we’d only be able to query for potential exploitation when it’s merged later on, rather than doing an audit at the point of learning about a compromise.

As far as I'm aware this isn't feasible: there isn't a good way (that I know of) to get the PR from a merge queue event.
