From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 5.0.4 -> 5.0.5
Date: Thu, 21 May 2026 09:37:18 +0000
Message-ID: <522407.c4506809896@nixpkgs.nixlore.dev>
In-Reply-To: <522407@nixpkgs.nixlore.dev>
References: <522407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522407#issuecomment-4506809896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522407-to-release-25.11 origin/release-25.11
cd .worktree/backport-522407-to-release-25.11
git switch --create backport-522407-to-release-25.11
git cherry-pick -x f8f070025465d29de268eec8b771d8b61f881ac0
```
