From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.146.0 -> 1.151.0
Date: Wed, 25 Feb 2026 20:06:38 +0000
Message-ID: <477530.c3961727591@nixpkgs.nixlore.dev>
In-Reply-To: <477530@nixpkgs.nixlore.dev>
References: <477530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477530#issuecomment-3961727591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477530-to-release-25.11 origin/release-25.11
cd .worktree/backport-477530-to-release-25.11
git switch --create backport-477530-to-release-25.11
git cherry-pick -x 145f09e1c7bde3f7ce34ff2b650fa1ebe55310e9
```
