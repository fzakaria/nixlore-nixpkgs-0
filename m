From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: update electron to 44
Date: Thu, 22 Oct 2026 21:34:04 +0000
Message-ID: <577483.c6351812119@nixpkgs.nixlore.dev>
In-Reply-To: <577483@nixpkgs.nixlore.dev>
References: <577483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577483#issuecomment-6351812119
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577483-to-release-26.05 origin/release-26.05
cd .worktree/backport-577483-to-release-26.05
git switch --create backport-577483-to-release-26.05
git cherry-pick -x 1b6a624e43cad2920b24a4069c6b5d3b98fa804e
```
