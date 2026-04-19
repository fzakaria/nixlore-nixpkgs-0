From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backintime: 1.5.6 -> 1.6.1
Date: Sun, 19 Apr 2026 18:39:42 +0000
Message-ID: <499443.c4276560978@nixpkgs.nixlore.dev>
In-Reply-To: <499443@nixpkgs.nixlore.dev>
References: <499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499443#issuecomment-4276560978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499443-to-release-25.11 origin/release-25.11
cd .worktree/backport-499443-to-release-25.11
git switch --create backport-499443-to-release-25.11
git cherry-pick -x f555ddafda99194b033ba4a2b93c3415fef6c53c 6dcb0fc58aa6f62b385a95eb79411043a06829f1 9e0c40162ea87227c2122475be9ff74897b748ae c7672db19cd153f2268d292939248fdae46460e2
```
