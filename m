From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole-web: 6.5.1 -> 6.6
Date: Tue, 14 Jul 2026 12:00:50 +0000
Message-ID: <539099.c4968911072@nixpkgs.nixlore.dev>
In-Reply-To: <539099@nixpkgs.nixlore.dev>
References: <539099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539099#issuecomment-4968911072
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539099-to-release-26.05 origin/release-26.05
cd .worktree/backport-539099-to-release-26.05
git switch --create backport-539099-to-release-26.05
git cherry-pick -x 86b56ed39abaaf4662998505e0e915257c42f8c5
```
