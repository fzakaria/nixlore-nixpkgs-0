From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 01:11:21 +0000
Message-ID: <528135.c4627280270@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4627280270
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess there should be something to be said generically for wrappers that are not cached, i.e. - nh or neovim. Either comma would have to adjust look up to packages not in nix-index or the index database would have to defer to non-cached packages somehow. 

I'm not completely sure what is the best decision here. But I do know that this comma issue is broader than just nh since some other wrapper packages do the same "no hydra builds" kind of thing.
