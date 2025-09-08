From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.7 -> 0.11.10
Date: Mon, 08 Sep 2025 12:26:19 +0000
Message-ID: <440668.c3266058672@nixpkgs.nixlore.dev>
In-Reply-To: <440668@nixpkgs.nixlore.dev>
References: <440668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440668#issuecomment-3266058672
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440668-to-release-25.05 origin/release-25.05
cd .worktree/backport-440668-to-release-25.05
git switch --create backport-440668-to-release-25.05
git cherry-pick -x 75a44cc7fe2aea03a9b57f3605763e7a9b1972ed
```
