From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {whichllm,dgpu}: nixpkgs compliance fixes
Date: Fri, 05 Jun 2026 14:46:47 +0000
Message-ID: <527806.c4632780721@nixpkgs.nixlore.dev>
In-Reply-To: <527806@nixpkgs.nixlore.dev>
References: <527806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527806#issuecomment-4632780721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527806-to-release-25.11 origin/release-25.11
cd .worktree/backport-527806-to-release-25.11
git switch --create backport-527806-to-release-25.11
git cherry-pick -x 9ea421e79625c45fe195836ce671126065acdcdd 12681f52ad4bfc67a18ba618f758b5e40cb4c827 91a6a623fb567683bfd8ab7f927ec98c2da86eee
```
