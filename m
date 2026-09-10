From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: 12.17.0 -> 12.17.2
Date: Thu, 10 Sep 2026 06:45:53 +0000
Message-ID: <559104.c5614344834@nixpkgs.nixlore.dev>
In-Reply-To: <559104@nixpkgs.nixlore.dev>
References: <559104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559104#issuecomment-5614344834
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559104-to-release-26.05 origin/release-26.05
cd .worktree/backport-559104-to-release-26.05
git switch --create backport-559104-to-release-26.05
git cherry-pick -x 95daa7b31d4cc9f3fa1e9674d29075599ae68d81
```
