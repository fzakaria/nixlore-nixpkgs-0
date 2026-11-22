From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.17.1 -> 0.17.2
Date: Sun, 22 Nov 2026 23:51:42 +0000
Message-ID: <591700.c7087886965@nixpkgs.nixlore.dev>
In-Reply-To: <591700@nixpkgs.nixlore.dev>
References: <591700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591700#issuecomment-7087886965
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64-darwin` build fails in the check phase: `soloist::owned::tests::a_child_dies_with_its_killed_parent` (new in 0.17.2) panics with "the child outlived its killed parent" in the Darwin sandbox.

I'm the maintainer but can't push to this branch, so the fix is in #591910: this update commit unchanged, plus a commit skipping that test on Darwin. Suggest closing this PR in favour of #591910 once it is green.
