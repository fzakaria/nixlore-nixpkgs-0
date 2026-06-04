From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django_6: 6.0.5 -> 6.0.6
Date: Thu, 04 Jun 2026 13:38:09 +0000
Message-ID: <527775.c4622665189@nixpkgs.nixlore.dev>
In-Reply-To: <527775@nixpkgs.nixlore.dev>
References: <527775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527775#issuecomment-4622665189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527775-to-release-26.05 origin/release-26.05
cd .worktree/backport-527775-to-release-26.05
git switch --create backport-527775-to-release-26.05
git cherry-pick -x 2dc12f9e904942f8f5ef9baf5263caddf40f347a d8bfa3584308fe5579c14bba2e9e8335bff667b8 83f160689f4ba180768712599743d64d0ec2554a
```
