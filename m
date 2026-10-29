From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.24.2864 -> 0.24.2949
Date: Thu, 29 Oct 2026 09:47:58 +0000
Message-ID: <580082.c6493412546@nixpkgs.nixlore.dev>
In-Reply-To: <580082@nixpkgs.nixlore.dev>
References: <580082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580082#issuecomment-6493412546
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580082-to-release-26.05 origin/release-26.05
cd .worktree/backport-580082-to-release-26.05
git switch --create backport-580082-to-release-26.05
git cherry-pick -x a3f1811ee44cf18e50c50fb778351c980375ff9a
```
