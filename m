From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 30 Dec 2025 14:54:01 +0000
Message-ID: <473846.c3699595332@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3699595332
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta 

> I didn't look into openllm or part-db.

- openllm: I actually came accross the problem myself last week, so I found a similar issue and left a [comment](https://github.com/NixOS/nixpkgs/issues/376692#issuecomment-3690600203).
- part-db: I'm not sure why your script flagged this one, but it's not part of this PR & it builds fine.
