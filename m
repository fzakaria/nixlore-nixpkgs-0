From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Sun, 03 May 2026 15:33:45 +0000
Message-ID: <513476.c4366524911@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4366524911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oooooh I get it now. Huuuuh, maybe locally add a `dontCheck` to warp?

That would work, and make it a lot simpler already. But I still couldn't just `nixpkgs-review` a PR like yours. I'd have to check it out and build *on that branch*, which also is a different kind of validation compared to nixpkgs-review which operates on the temporary merge with the target branch.
