From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 18:39:54 +0000
Message-ID: <433057.c3180548055@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3180548055
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR run compares against "the target branch". The commit the "test merge commit" merges into is the last commit on the target branch. The Eval run we use for comparison is the Eval run _from the Merge Queue_ - but ofc, not from _this_ PR, but from whatever was last merged into the target branch.

Doesn’t this mean that a PR “a: 1 → 2” merged into a branch that gained a commit “b: 3 → 4” since the CI run on the PR would be considered to differ between Nix and Lix, because the Nix eval has “b: 4 → 3” relative to the Lix one?

(Maybe we should move this to another issue though.)
