From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 5.6.0 -> 5.6.1
Date: Mon, 02 Nov 2026 12:38:46 +0000
Message-ID: <581285.c6577357986@nixpkgs.nixlore.dev>
In-Reply-To: <581285@nixpkgs.nixlore.dev>
References: <581285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581285#issuecomment-6577357986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581285-to-release-26.05 origin/release-26.05
cd .worktree/backport-581285-to-release-26.05
git switch --create backport-581285-to-release-26.05
git cherry-pick -x e4912629cee86476cccdaa1043a37e197bfe0ed1
```
