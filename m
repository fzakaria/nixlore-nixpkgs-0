From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 16:53:41 +0000
Message-ID: <433057.c3180207110@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3180207110
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could, however, either run both Nix _and_ Lix in the merge queue or run one of these in the merge queue and the other in PRs (where we still need Eval for labeling anyway). The former would still double the required resources, so I prefer the latter. Making both of these required and comparing the results (we already do) should give us the same kind of "test two branches, assume the fork point is likely good as well" verification for Nix 2.18. I think this would be a very good result already and a big improvement over what had been the status quo until recently.

I don’t think we can compare results between something done on a PR and something done on a later queue entry, as they will have different bases?
