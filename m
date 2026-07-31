From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.48.1 -> 0.48.2
Date: Fri, 31 Jul 2026 21:45:32 +0000
Message-ID: <547413.c5147736590@nixpkgs.nixlore.dev>
In-Reply-To: <547413@nixpkgs.nixlore.dev>
References: <547413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547413#issuecomment-5147736590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547413-to-release-26.05 origin/release-26.05
cd .worktree/backport-547413-to-release-26.05
git switch --create backport-547413-to-release-26.05
git cherry-pick -x 774a69f5381cfaa4109b5777590acf9d4f8f4ea2
```
