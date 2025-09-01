From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Mon, 01 Sep 2025 18:22:35 +0000
Message-ID: <437195.r3174334601@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#pullrequestreview-3174334601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Overall this change seems fine. It could hurt `nix-env` performance which is maybe worth testing since it could be problematic for unrelated downstream use.

I looked at both Eval and the tarball, both of which heavily use `nix-env`. Both are exactly the same in this PR and a random different PR that was just merged to master, time-wise.

So I don't think this will make a difference.

Needs a rebase. And, as mentioned earlier, improved commit message, aka "refactor", not eval and build.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
