From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gstreamer: 1.26.5 -> 1.26.11
Date: Sat, 21 Mar 2026 08:23:48 +0000
Message-ID: <500412.c4102832289@nixpkgs.nixlore.dev>
In-Reply-To: <500412@nixpkgs.nixlore.dev>
References: <500412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500412#issuecomment-4102832289
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-500412-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-500412-to-staging-25.11
git switch --create backport-500412-to-staging-25.11
git cherry-pick -x f9e91528eb8c38ec2cebc29ff61bb819b1a560a8 776c1caddbf88fd3d9388b999ea4c85cab87956b b6c0061b8ec0713f4395d445bb94d742e7c9b182
```
