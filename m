From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wechat: add update script; 4.1.13.8 -> 4.1.13.26; 4.1.13.59-269627 -> 4.1.15.55-270135 (darwin)
Date: Mon, 19 Oct 2026 08:04:07 +0000
Message-ID: <574719.c6262583869@nixpkgs.nixlore.dev>
In-Reply-To: <574719@nixpkgs.nixlore.dev>
References: <574719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574719#issuecomment-6262583869
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574719-to-release-26.05 origin/release-26.05
cd .worktree/backport-574719-to-release-26.05
git switch --create backport-574719-to-release-26.05
git cherry-pick -x 469ff9b993c4a4375cca676c2c7255c43501b9ff d8941b86714968bd220fba77912fac5d0ffd149b b6c6226b61cd0e89b684f832a6336fb7804a93c3 a1b2eaf6387faf227d1d94f061dd60ff95d40b8d
```
