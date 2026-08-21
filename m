From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 13.1.3 -> 13.1.4, fix CVE-2026-17183
Date: Fri, 21 Aug 2026 21:28:26 +0000
Message-ID: <555114.c5375605579@nixpkgs.nixlore.dev>
In-Reply-To: <555114@nixpkgs.nixlore.dev>
References: <555114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555114#issuecomment-5375605579
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555114-to-release-26.05 origin/release-26.05
cd .worktree/backport-555114-to-release-26.05
git switch --create backport-555114-to-release-26.05
git cherry-pick -x f965dc431092ff21902d442275b289420f5cc705
```
