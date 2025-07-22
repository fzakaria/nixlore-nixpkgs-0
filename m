From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.5.3.2773 -> 6.5.7.3298
Date: Tue, 22 Jul 2025 17:59:06 +0000
Message-ID: <427520.c3104126732@nixpkgs.nixlore.dev>
In-Reply-To: <427520@nixpkgs.nixlore.dev>
References: <427520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427520#issuecomment-3104126732
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427520-to-release-25.05 origin/release-25.05
cd .worktree/backport-427520-to-release-25.05
git switch --create backport-427520-to-release-25.05
git cherry-pick -x 22ac4204025b0db6388862e8683818bf98dd2af6
```
