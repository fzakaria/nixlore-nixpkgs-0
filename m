From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 17 Dec 2025 17:45:49 +0000
Message-ID: <452275.c3666477296@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3666477296
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not taking the tree-sitter-grammars package set and overriding it with the versions specified upstream because many grammars were missing

I believe it makes more sense to have all grammars available at top level and then have editors override them. 
It's more elegant IMO for vscode/neovim to override a generic top level grammar than having to override one from the helix.tree-sitter-grammars. 
If we are missing grammars at the top-level, I would rather add them there than add them just to helix.
