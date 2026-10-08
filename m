From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: use system `sqlite`
Date: Thu, 08 Oct 2026 22:07:45 +0000
Message-ID: <571622.c6069981768@nixpkgs.nixlore.dev>
In-Reply-To: <571622@nixpkgs.nixlore.dev>
References: <571622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571622#issuecomment-6069981768
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571622-to-release-26.05 origin/release-26.05
cd .worktree/backport-571622-to-release-26.05
git switch --create backport-571622-to-release-26.05
git cherry-pick -x b46deac0d94ddef2fd9b8e1dc19a5bffc372a875
```
