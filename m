From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.13 -> 8.4.14
Date: Sun, 02 Nov 2025 11:35:49 +0000
Message-ID: <457594.c3477888433@nixpkgs.nixlore.dev>
In-Reply-To: <457594@nixpkgs.nixlore.dev>
References: <457594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457594#issuecomment-3477888433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-457594-to-release-25.05 origin/release-25.05
cd .worktree/backport-457594-to-release-25.05
git switch --create backport-457594-to-release-25.05
git cherry-pick -x efa1a8f4f59ceefb266971ce3f06338283cbdbc7
```
