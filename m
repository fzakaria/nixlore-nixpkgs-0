From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshell 0.0.36 -> 0.0.116
Date: Mon, 31 Aug 2026 08:51:56 +0000
Message-ID: <558109.r5064524661@nixpkgs.nixlore.dev>
In-Reply-To: <558109@nixpkgs.nixlore.dev>
References: <558109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558109#pullrequestreview-5064524661
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

And yes, the new `openshell-server` drags in flaky tests, but i think we can get around this by using `writableTmpDirAsHomeHook` (`nativeCheckInputs`).

Your commit also need some changes:
- changes on `maintainer-list.nix` should be on it's own separate commit
- please squash your commit so theres bump, add maintainer to `maintainer-list.nix`, add yourself to this package's maintainer list commits.
- Also your git identity seems to not linked to your github profile?
