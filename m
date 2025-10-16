From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.5.0 -> 2025.9.0
Date: Thu, 16 Oct 2025 17:15:39 +0000
Message-ID: <448577.c3411872474@nixpkgs.nixlore.dev>
In-Reply-To: <448577@nixpkgs.nixlore.dev>
References: <448577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448577#issuecomment-3411872474
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448577-to-release-25.05 origin/release-25.05
cd .worktree/backport-448577-to-release-25.05
git switch --create backport-448577-to-release-25.05
git cherry-pick -x 299202371c1b84c86ac6e57c9bcc5a75b572af1b 4af05f918e6ca929dbce6d588e722d3045ce2a93
```
