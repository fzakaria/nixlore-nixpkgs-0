From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.12.2 -> 3.13.0
Date: Fri, 08 May 2026 21:01:47 +0000
Message-ID: <518160.c4409826978@nixpkgs.nixlore.dev>
In-Reply-To: <518160@nixpkgs.nixlore.dev>
References: <518160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518160#issuecomment-4409826978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518160-to-release-25.11 origin/release-25.11
cd .worktree/backport-518160-to-release-25.11
git switch --create backport-518160-to-release-25.11
git cherry-pick -x 16ccd7307bb82d3617ec2195805ce75fa2a7dcd5
```
