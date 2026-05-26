From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.0 -> 4.6.1
Date: Tue, 26 May 2026 00:14:34 +0000
Message-ID: <524251.c4538313327@nixpkgs.nixlore.dev>
In-Reply-To: <524251@nixpkgs.nixlore.dev>
References: <524251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524251#issuecomment-4538313327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-524251-to-release-25.11 origin/release-25.11
cd .worktree/backport-524251-to-release-25.11
git switch --create backport-524251-to-release-25.11
git cherry-pick -x 7e694d87970c8a280ac5420a5af2738a63ed2711
```
