From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: 2.1.0 -> 2.2.0
Date: Thu, 24 Jul 2025 15:31:11 +0000
Message-ID: <426652.c3113927262@nixpkgs.nixlore.dev>
In-Reply-To: <426652@nixpkgs.nixlore.dev>
References: <426652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426652#issuecomment-3113927262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426652-to-release-25.05 origin/release-25.05
cd .worktree/backport-426652-to-release-25.05
git switch --create backport-426652-to-release-25.05
git cherry-pick -x 5bd538caf1063829431df122b4053d817a758348
```
