From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 23 Dec 2025 13:15:06 +0000
Message-ID: <452275.c3686603688@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3686603688
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO as each of these do add a standalone package it would be ideal to split into a set of init commits for each

I considered that but I didn't want to add noise in this PR. However at this point I can try to do that in another PR.

> Likely a task that could be 'vibe' tooled safely though if comfortable.

Yeah I've already got some help from an AI tool for adding all the grammars that were missing automatically, unfortunately it wasn't able to get the license and the versions for many of them so I had to manually adjust them.

For this reason I may have missed other duplicated grammars. 


Everything else is fine however? Like the new `tree-sitter.grammarsScope` and the new Codeberg fetcher?
