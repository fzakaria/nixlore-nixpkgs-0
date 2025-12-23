From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 23 Dec 2025 12:35:33 +0000
Message-ID: <452275.r3607778969@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#pullrequestreview-3607778969
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the tree-sitter side, there is a _heap_ of new grammars being added here. That is a good thing but is also fairly opaque / occluded by the intent of this PR.

Overall structure of the additions look fine. From a very surface level check though there's potentially a bit of duplication. At a minimum I'd recommend a deeper review of these ahead of merge (I've not done that). IMO as each of these do add a standalone package it would be ideal to split into a set of `init` commits for each but appreciate there's a bit of overhead to that if attempted manually. Likely a task that could be 'vibe' tooled safely though if comfortable.
