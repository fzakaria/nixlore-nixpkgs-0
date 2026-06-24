From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.20.1 -> 0.20.2
Date: Wed, 24 Jun 2026 13:17:55 +0000
Message-ID: <534252.c4789697367@nixpkgs.nixlore.dev>
In-Reply-To: <534252@nixpkgs.nixlore.dev>
References: <534252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534252#issuecomment-4789697367
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-534252-to-release-25.11 origin/release-25.11
cd .worktree/backport-534252-to-release-25.11
git switch --create backport-534252-to-release-25.11
git cherry-pick -x 8aac9be20f0471255d85d3d64c3d6c4f482796ec
```
