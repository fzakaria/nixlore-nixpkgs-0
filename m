From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 03:28:42 +0000
Message-ID: <593345.c7181753722@nixpkgs.nixlore.dev>
In-Reply-To: <593345@nixpkgs.nixlore.dev>
References: <593345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593345#issuecomment-7181753722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593345-to-release-26.05 origin/release-26.05
cd .worktree/backport-593345-to-release-26.05
git switch --create backport-593345-to-release-26.05
git cherry-pick -x 18aa57eac521b3b9dd6a071a597530c2dc5ee4ac
```
