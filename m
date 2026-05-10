From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 2.3.0 -> 2.3.2
Date: Sun, 10 May 2026 09:45:07 +0000
Message-ID: <518429.c4414980752@nixpkgs.nixlore.dev>
In-Reply-To: <518429@nixpkgs.nixlore.dev>
References: <518429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518429#issuecomment-4414980752
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518429-to-release-25.11 origin/release-25.11
cd .worktree/backport-518429-to-release-25.11
git switch --create backport-518429-to-release-25.11
git cherry-pick -x bd2b09f820d9693489f72e0bc78e2c22d075173b
```
