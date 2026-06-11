From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.63.5 -> 2.63.14
Date: Thu, 11 Jun 2026 15:10:55 +0000
Message-ID: <530744.c4682040693@nixpkgs.nixlore.dev>
In-Reply-To: <530744@nixpkgs.nixlore.dev>
References: <530744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530744#issuecomment-4682040693
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530744-to-release-25.11 origin/release-25.11
cd .worktree/backport-530744-to-release-25.11
git switch --create backport-530744-to-release-25.11
git cherry-pick -x bd64720c1771d16e956e859c819f993a5eaa5088
```
