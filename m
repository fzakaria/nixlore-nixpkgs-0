From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-ptb: 0.0.168 -> 0.0.169
Date: Fri, 05 Dec 2025 12:47:06 +0000
Message-ID: <467964.c3616802767@nixpkgs.nixlore.dev>
In-Reply-To: <467964@nixpkgs.nixlore.dev>
References: <467964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467964#issuecomment-3616802767
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467964-to-release-25.05 origin/release-25.05
cd .worktree/backport-467964-to-release-25.05
git switch --create backport-467964-to-release-25.05
git cherry-pick -x 3d1b37eb7ba6bed2126b3c515b89042bf338f33f
```
