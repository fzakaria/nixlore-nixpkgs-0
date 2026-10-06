From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zabbix: 6.0.47 -> 6.0.48; 7.0.28 -> 7.0.29; 7.4.12 -> 7.4.13
Date: Tue, 06 Oct 2026 14:28:56 +0000
Message-ID: <547054.c6018472721@nixpkgs.nixlore.dev>
In-Reply-To: <547054@nixpkgs.nixlore.dev>
References: <547054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547054#issuecomment-6018472721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547054-to-release-26.05 origin/release-26.05
cd .worktree/backport-547054-to-release-26.05
git switch --create backport-547054-to-release-26.05
git cherry-pick -x 0572e0b17e5af00b536a1418df2abd360cbf3421 2adf08ea57909c04157ab9fab0774a89e9fe5eb4 e38aedfba240450af9c6e44e4cdcfe2125896e09
```
