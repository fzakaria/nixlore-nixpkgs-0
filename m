From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.3.35 -> 2.3.41
Date: Sat, 24 Jan 2026 02:38:37 +0000
Message-ID: <482619.c3793565722@nixpkgs.nixlore.dev>
In-Reply-To: <482619@nixpkgs.nixlore.dev>
References: <482619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482619#issuecomment-3793565722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482619-to-release-25.11 origin/release-25.11
cd .worktree/backport-482619-to-release-25.11
git switch --create backport-482619-to-release-25.11
git cherry-pick -x cae13786dc2bf8bc41222ee069bd2edbc91c7677
```
