From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koito: init at 0.3.2, nixos/koito: init module
Date: Mon, 29 Jun 2026 15:42:36 +0000
Message-ID: <529576.c4834363755@nixpkgs.nixlore.dev>
In-Reply-To: <529576@nixpkgs.nixlore.dev>
References: <529576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529576#issuecomment-4834363755
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529576-to-release-26.05 origin/release-26.05
cd .worktree/backport-529576-to-release-26.05
git switch --create backport-529576-to-release-26.05
git cherry-pick -x e973b969852edb6ff232f7e80cbf94704cd30554 25851326c15e01d67ced855bb39f4175efd20dee
```
