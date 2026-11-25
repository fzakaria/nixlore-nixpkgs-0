From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: 2.1.7 -> 2.1.8
Date: Wed, 25 Nov 2026 11:27:59 +0000
Message-ID: <592598.c7161083506@nixpkgs.nixlore.dev>
In-Reply-To: <592598@nixpkgs.nixlore.dev>
References: <592598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592598#issuecomment-7161083506
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592598-to-release-26.05 origin/release-26.05
cd .worktree/backport-592598-to-release-26.05
git switch --create backport-592598-to-release-26.05
git cherry-pick -x ebc57cd73b742059c68f5244dfa1c8d6b22e23be
```
