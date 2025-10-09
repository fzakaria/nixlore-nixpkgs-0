From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: 4.0beta30 -> 4.0beta33
Date: Thu, 09 Oct 2025 21:26:06 +0000
Message-ID: <450300.c3387540782@nixpkgs.nixlore.dev>
In-Reply-To: <450300@nixpkgs.nixlore.dev>
References: <450300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450300#issuecomment-3387540782
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450300-to-release-25.05 origin/release-25.05
cd .worktree/backport-450300-to-release-25.05
git switch --create backport-450300-to-release-25.05
git cherry-pick -x ae322a3d9a7efdf77c03fb621380056d7562a451
```
