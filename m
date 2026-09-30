From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Wed, 30 Sep 2026 12:44:01 +0000
Message-ID: <567511.r5366074587@nixpkgs.nixlore.dev>
In-Reply-To: <567511@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#pullrequestreview-5366074587
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a few small things.

A common problem pattern that I found was that lib was not imported before its use in the examples.

Overall, I'm quite happy with this change. I see many nix beginners not knowing that `lib.getExe` and `lib.getExe'` exist. Thus, I think promoting them in docs is a good idea.
