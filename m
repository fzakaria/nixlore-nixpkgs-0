From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esp-generate: 1.2.0 -> 1.3.0
Date: Fri, 24 Apr 2026 16:57:33 +0000
Message-ID: <513105.c4314895971@nixpkgs.nixlore.dev>
In-Reply-To: <513105@nixpkgs.nixlore.dev>
References: <513105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513105#issuecomment-4314895971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513105-to-release-25.11 origin/release-25.11
cd .worktree/backport-513105-to-release-25.11
git switch --create backport-513105-to-release-25.11
git cherry-pick -x 17388102f5ad3f24121d530cefb396ffdcc51e96
```
