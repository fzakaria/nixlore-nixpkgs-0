From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-grammars: implement checkTreeSitterJson escape hatch
Date: Fri, 26 Jun 2026 15:44:38 +0000
Message-ID: <535039.c4811107737@nixpkgs.nixlore.dev>
In-Reply-To: <535039@nixpkgs.nixlore.dev>
References: <535039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535039#issuecomment-4811107737
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was created when I was reading [`afe8299` (#442281)](https://github.com/NixOS/nixpkgs/pull/442281/changes/afe82997e608c19f386d39a83498819b9e7a28b2) and saw the recommendation to use `checkTreeSitterJson` but it looks like that was just stale commit message history and the real lever is the `excludeBrokenTreeSitterJson` that @stepbrobd called out. Closing this since it achieves the same goal of not blocking a grammar from being updated due to a strict check that shouldn't block truly.
