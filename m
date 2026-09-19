From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud35: init at 35.0.0
Date: Sat, 19 Sep 2026 18:49:11 +0000
Message-ID: <564265.c5744477081@nixpkgs.nixlore.dev>
In-Reply-To: <564265@nixpkgs.nixlore.dev>
References: <564265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564265#issuecomment-5744477081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564265-to-release-26.05 origin/release-26.05
cd .worktree/backport-564265-to-release-26.05
git switch --create backport-564265-to-release-26.05
git cherry-pick -x 5efade623f76eb10a8aedd7a2cfce0c51cde909b
```
