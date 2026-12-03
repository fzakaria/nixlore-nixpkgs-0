From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.15.17 -> 1.15.20
Date: Thu, 03 Dec 2026 17:18:25 +0000
Message-ID: <594260.c7386297783@nixpkgs.nixlore.dev>
In-Reply-To: <594260@nixpkgs.nixlore.dev>
References: <594260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594260#issuecomment-7386297783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594260-to-release-26.05 origin/release-26.05
cd .worktree/backport-594260-to-release-26.05
git switch --create backport-594260-to-release-26.05
git cherry-pick -x f54d64f0a0177ffcc2bceceacb7ddb82ab4ee3dd
```
