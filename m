From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin{,-web}: 10.11.6 -> 10.11.7
Date: Wed, 01 Apr 2026 07:07:18 +0000
Message-ID: <505528.c4168005783@nixpkgs.nixlore.dev>
In-Reply-To: <505528@nixpkgs.nixlore.dev>
References: <505528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505528#issuecomment-4168005783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505528-to-release-25.11 origin/release-25.11
cd .worktree/backport-505528-to-release-25.11
git switch --create backport-505528-to-release-25.11
git cherry-pick -x ca421165527b909ed7a23fa1e1344e426292078b
```
