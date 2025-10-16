From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.13.3 -> 1.13.4
Date: Thu, 16 Oct 2025 16:37:03 +0000
Message-ID: <452635.c3411723010@nixpkgs.nixlore.dev>
In-Reply-To: <452635@nixpkgs.nixlore.dev>
References: <452635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452635#issuecomment-3411723010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452635-to-release-25.05 origin/release-25.05
cd .worktree/backport-452635-to-release-25.05
git switch --create backport-452635-to-release-25.05
git cherry-pick -x 4a6910ee39790aba516b99f16f103a85f71f3ba9
```
