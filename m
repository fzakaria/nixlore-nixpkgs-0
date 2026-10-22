From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: 1.2.5 -> 1.2.6
Date: Thu, 22 Oct 2026 13:56:48 +0000
Message-ID: <577360.c6342553107@nixpkgs.nixlore.dev>
In-Reply-To: <577360@nixpkgs.nixlore.dev>
References: <577360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577360#issuecomment-6342553107
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577360-to-release-26.05 origin/release-26.05
cd .worktree/backport-577360-to-release-26.05
git switch --create backport-577360-to-release-26.05
git cherry-pick -x 26ecd1576dd95ff1422343a4ebab2c51046c4581
```
