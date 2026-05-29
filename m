From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 4.2.3 -> 4.2.4
Date: Fri, 29 May 2026 09:51:58 +0000
Message-ID: <491246.c4573480344@nixpkgs.nixlore.dev>
In-Reply-To: <491246@nixpkgs.nixlore.dev>
References: <491246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491246#issuecomment-4573480344
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491246-to-release-25.11 origin/release-25.11
cd .worktree/backport-491246-to-release-25.11
git switch --create backport-491246-to-release-25.11
git cherry-pick -x ec0d467e95331b1f2068c825c691b59ba34c9f58
```
