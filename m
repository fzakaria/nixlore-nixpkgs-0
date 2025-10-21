From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-20 -> GE-Proton10-21
Date: Tue, 21 Oct 2025 13:14:24 +0000
Message-ID: <453983.c3426581535@nixpkgs.nixlore.dev>
In-Reply-To: <453983@nixpkgs.nixlore.dev>
References: <453983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453983#issuecomment-3426581535
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453983-to-release-25.05 origin/release-25.05
cd .worktree/backport-453983-to-release-25.05
git switch --create backport-453983-to-release-25.05
git cherry-pick -x 91ef0478c98baa99c6edf6acf44e81d9fd3a1e78
```
