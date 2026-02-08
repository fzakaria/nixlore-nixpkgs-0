From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psysh: 0.12.7 -> 0.12.19
Date: Sun, 08 Feb 2026 13:16:20 +0000
Message-ID: <488301.c3867149688@nixpkgs.nixlore.dev>
In-Reply-To: <488301@nixpkgs.nixlore.dev>
References: <488301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488301#issuecomment-3867149688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488301-to-release-25.11 origin/release-25.11
cd .worktree/backport-488301-to-release-25.11
git switch --create backport-488301-to-release-25.11
git cherry-pick -x aae6550ebacef5e07acb20aeec5810c944418568 0972214554d3a2be83f69d32f81ef6ef6bd14dfc
```
