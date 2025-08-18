From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-material: modernize, fix
Date: Mon, 18 Aug 2025 11:53:32 +0000
Message-ID: <434692.c3196337117@nixpkgs.nixlore.dev>
In-Reply-To: <434692@nixpkgs.nixlore.dev>
References: <434692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434692#issuecomment-3196337117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434692-to-release-25.05 origin/release-25.05
cd .worktree/backport-434692-to-release-25.05
git switch --create backport-434692-to-release-25.05
git cherry-pick -x db168f1f1bb05c655f93828a72417f31ea504bca
```
