From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 22 Dec 2025 21:28:32 +0000
Message-ID: <452275.c3684241527@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3684241527
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto now that #408414 has been merged I've rebased onto `master`. I did what you said basically, now I'm using the tree-sitter-grammars package set overriding the versions with the ones provided by the lockfile.
In order to (cleanly) do this I also had to do a few small changes to the `tree-sitter-grammars` machinery. I've also added more than one hundred of grammars with myself as maintainer adding licenses wherever available, I've tried doing this automatically with a script so it may miss the license somewhere.

@kimburgess this uses what you just did and adds `makeScope`, I would also like to get a review from you if possible. Feel free to ignore everything related to helix.

Since there are a lot of comments now and the PR changed shape several times I'm trying to keep an up to date comment at the beginning.

Please ignore the CI failures for now, before spending time on fixing them I would like to understand if you like the new approach.
