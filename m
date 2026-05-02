From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_10: init at 1.10.0
Date: Sat, 02 May 2026 13:58:33 +0000
Message-ID: <515478.c4363960563@nixpkgs.nixlore.dev>
In-Reply-To: <515478@nixpkgs.nixlore.dev>
References: <515478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515478#issuecomment-4363960563
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515478-to-release-25.11 origin/release-25.11
cd .worktree/backport-515478-to-release-25.11
git switch --create backport-515478-to-release-25.11
git cherry-pick -x d062d65d6118ccd28d06dba4fa44229f33277d2f
```
