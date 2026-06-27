From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 1.1.2 -> 1.3.0
Date: Sat, 27 Jun 2026 14:59:09 +0000
Message-ID: <531499.c4818570211@nixpkgs.nixlore.dev>
In-Reply-To: <531499@nixpkgs.nixlore.dev>
References: <531499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531499#issuecomment-4818570211
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-531499-to-release-25.11 origin/release-25.11
cd .worktree/backport-531499-to-release-25.11
git switch --create backport-531499-to-release-25.11
git cherry-pick -x a698ab77137a765340f98baa7ae4fedc6bbffaef
```
