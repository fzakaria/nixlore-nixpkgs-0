From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebird_3: 3.0.12 -> 3.0.13
Date: Tue, 09 Sep 2025 09:52:06 +0000
Message-ID: <441313.c3269863842@nixpkgs.nixlore.dev>
In-Reply-To: <441313@nixpkgs.nixlore.dev>
References: <441313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441313#issuecomment-3269863842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441313-to-release-25.05 origin/release-25.05
cd .worktree/backport-441313-to-release-25.05
git switch --create backport-441313-to-release-25.05
git cherry-pick -x 6c9f81f034c330ce89b69eee69bf22fedb5339af
```
