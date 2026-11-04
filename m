From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 156.0.8078.79 -> 157.0.8103.38
Date: Wed, 04 Nov 2026 15:59:21 +0000
Message-ID: <582857.c6635382580@nixpkgs.nixlore.dev>
In-Reply-To: <582857@nixpkgs.nixlore.dev>
References: <582857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582857#issuecomment-6635382580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582857-to-release-26.05 origin/release-26.05
cd .worktree/backport-582857-to-release-26.05
git switch --create backport-582857-to-release-26.05
git cherry-pick -x cbe094a83aad0c6d7f9ddcebf2401e724ec62272
```
