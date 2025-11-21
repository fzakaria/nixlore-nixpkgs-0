From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: 2.0.2 -> 2.1.0
Date: Fri, 21 Nov 2025 20:06:12 +0000
Message-ID: <460206.c3564431611@nixpkgs.nixlore.dev>
In-Reply-To: <460206@nixpkgs.nixlore.dev>
References: <460206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460206#issuecomment-3564431611
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460206-to-release-25.05 origin/release-25.05
cd .worktree/backport-460206-to-release-25.05
git switch --create backport-460206-to-release-25.05
git cherry-pick -x b02ebdfb7e69ba509791761783304daf199d319b
```
