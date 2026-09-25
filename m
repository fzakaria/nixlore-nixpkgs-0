From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa-unwrapped: 2.19.0 -> 2.20.0, switch to finalAttrs
Date: Fri, 25 Sep 2026 15:02:57 +0000
Message-ID: <565454.c5834603912@nixpkgs.nixlore.dev>
In-Reply-To: <565454@nixpkgs.nixlore.dev>
References: <565454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565454#issuecomment-5834603912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565454-to-release-26.05 origin/release-26.05
cd .worktree/backport-565454-to-release-26.05
git switch --create backport-565454-to-release-26.05
git cherry-pick -x 8aea7c492e97e8b1bb66f1359e90595c84662924 72de51ae86ed8648b739e8f0633e5ead27b7fa52
```
