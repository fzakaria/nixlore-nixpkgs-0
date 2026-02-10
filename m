From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr: 26.1.2 -> 26.2.0
Date: Tue, 10 Feb 2026 12:27:58 +0000
Message-ID: <488509.c3877292663@nixpkgs.nixlore.dev>
In-Reply-To: <488509@nixpkgs.nixlore.dev>
References: <488509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488509#issuecomment-3877292663
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488509-to-release-25.11 origin/release-25.11
cd .worktree/backport-488509-to-release-25.11
git switch --create backport-488509-to-release-25.11
git cherry-pick -x 10de3cd61e76921c7b2821baa41fbd57f28be6fe
```
