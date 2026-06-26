From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.71.1 -> 0.71.2
Date: Fri, 26 Jun 2026 19:18:07 +0000
Message-ID: <533289.c4812709772@nixpkgs.nixlore.dev>
In-Reply-To: <533289@nixpkgs.nixlore.dev>
References: <533289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533289#issuecomment-4812709772
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533289-to-release-26.05 origin/release-26.05
cd .worktree/backport-533289-to-release-26.05
git switch --create backport-533289-to-release-26.05
git cherry-pick -x 92e3bed1d49fd401b70c38943246e69f70854eb5
```
