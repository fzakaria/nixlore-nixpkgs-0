From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfetto{,-sdk}: 59.1 -> 59.2
Date: Tue, 08 Dec 2026 13:52:55 +0000
Message-ID: <599248.c7519114890@nixpkgs.nixlore.dev>
In-Reply-To: <599248@nixpkgs.nixlore.dev>
References: <599248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599248#issuecomment-7519114890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599248-to-release-26.05 origin/release-26.05
cd .worktree/backport-599248-to-release-26.05
git switch --create backport-599248-to-release-26.05
git cherry-pick -x 91b229f1df4109f0a44f5023f608592a34ee8a73
```
