From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 26.03.3 -> 26.05
Date: Sun, 07 Jun 2026 11:16:24 +0000
Message-ID: <517389.c4642332964@nixpkgs.nixlore.dev>
In-Reply-To: <517389@nixpkgs.nixlore.dev>
References: <517389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517389#issuecomment-4642332964
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517389-to-release-25.11 origin/release-25.11
cd .worktree/backport-517389-to-release-25.11
git switch --create backport-517389-to-release-25.11
git cherry-pick -x 9b735aa0c2716d7eda5355e039d8161f3b8dab0d
```
