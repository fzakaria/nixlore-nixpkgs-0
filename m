From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshfs-fuse: 3.7.5 -> 3.7.6
Date: Mon, 01 Jun 2026 14:49:17 +0000
Message-ID: <526462.c4593715141@nixpkgs.nixlore.dev>
In-Reply-To: <526462@nixpkgs.nixlore.dev>
References: <526462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526462#issuecomment-4593715141
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526462-to-release-25.11 origin/release-25.11
cd .worktree/backport-526462-to-release-25.11
git switch --create backport-526462-to-release-25.11
git cherry-pick -x a674cc38b95b964efc6c65073ae949e70ee0030f 35e60c722fe4514311566b30cb5c3251d81dbde8
```
