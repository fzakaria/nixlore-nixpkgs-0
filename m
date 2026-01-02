From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 4.77.0 -> 4.78.0
Date: Fri, 02 Jan 2026 09:18:54 +0000
Message-ID: <475915.c3704826578@nixpkgs.nixlore.dev>
In-Reply-To: <475915@nixpkgs.nixlore.dev>
References: <475915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475915#issuecomment-3704826578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475915-to-release-25.11 origin/release-25.11
cd .worktree/backport-475915-to-release-25.11
git switch --create backport-475915-to-release-25.11
git cherry-pick -x a67f00ed4439b924fef08c5da204485dddb5539b
```
