From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] filebrowser: use nodejs-slim for frontend, refactor
Date: Sat, 13 Jun 2026 10:05:27 +0000
Message-ID: <528537.c4698205860@nixpkgs.nixlore.dev>
In-Reply-To: <528537@nixpkgs.nixlore.dev>
References: <528537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528537#issuecomment-4698205860
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528537-to-release-26.05 origin/release-26.05
cd .worktree/backport-528537-to-release-26.05
git switch --create backport-528537-to-release-26.05
git cherry-pick -x 41320d7fa9cdc53a6c33269ee795d7ddf120b26d 061f52e7b342cbff501890f83cd018190d70b6ef 9d170ff9047a68fcee65fa6b6873eeb458799977 d1995efb0417cce3bf2834236324242d4a8b059d
```
