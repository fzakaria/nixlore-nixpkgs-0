From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Reverted] First-class GitHub team reviews
Date: Tue, 28 Oct 2025 04:59:03 +0000
Message-ID: <456341.c3454569836@nixpkgs.nixlore.dev>
In-Reply-To: <456341@nixpkgs.nixlore.dev>
References: <456341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456341#issuecomment-3454569836
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456341-to-release-25.05 origin/release-25.05
cd .worktree/backport-456341-to-release-25.05
git switch --create backport-456341-to-release-25.05
git cherry-pick -x dabc1fab6e55e67f3afd564eadff5a9b11aa83a3 e6c822f51f5f24479de38d1c0cd6a00516b401e9 60773fe3c402137cda6c4bf5f93d670f6bc5ad84
```
