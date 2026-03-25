From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.6.20 -> 2.6.21
Date: Wed, 25 Mar 2026 06:07:06 +0000
Message-ID: <502947.c4124043648@nixpkgs.nixlore.dev>
In-Reply-To: <502947@nixpkgs.nixlore.dev>
References: <502947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502947#issuecomment-4124043648
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502947-to-release-25.11 origin/release-25.11
cd .worktree/backport-502947-to-release-25.11
git switch --create backport-502947-to-release-25.11
git cherry-pick -x 197b67a40d810e97f930e4dd87f7ad7ec2c640e4
```
