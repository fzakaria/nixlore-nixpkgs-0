From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.nicegui: 3.6.1 -> 3.7.1
Date: Wed, 11 Feb 2026 15:50:47 +0000
Message-ID: <488530.c3885321333@nixpkgs.nixlore.dev>
In-Reply-To: <488530@nixpkgs.nixlore.dev>
References: <488530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488530#issuecomment-3885321333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488530-to-release-25.11 origin/release-25.11
cd .worktree/backport-488530-to-release-25.11
git switch --create backport-488530-to-release-25.11
git cherry-pick -x 5b1eefc30094b2a73cf3308be51902a293ba65c5 cb8762aa46c3111e2951ccef9758e9086a1b9c17 e6529f5da55a1c1d5dc8bcc493aee1a6ab6694b1
```
