From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: 0.107.65 -> 0.107.69
Date: Sat, 15 Nov 2025 12:49:27 +0000
Message-ID: <461052.c3536460033@nixpkgs.nixlore.dev>
In-Reply-To: <461052@nixpkgs.nixlore.dev>
References: <461052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461052#issuecomment-3536460033
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461052-to-release-25.05 origin/release-25.05
cd .worktree/backport-461052-to-release-25.05
git switch --create backport-461052-to-release-25.05
git cherry-pick -x c870ad4862046e20d63947bad6bf3eb4450d6aac 065da26e0778912d3023c3bf0bb6dbf8fd08aece
```
