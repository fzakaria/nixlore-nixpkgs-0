From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goshs: 2.0.0-beta.5 -> 2.0.1
Date: Wed, 15 Apr 2026 11:44:14 +0000
Message-ID: <510208.c4251693083@nixpkgs.nixlore.dev>
In-Reply-To: <510208@nixpkgs.nixlore.dev>
References: <510208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510208#issuecomment-4251693083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510208-to-release-25.11 origin/release-25.11
cd .worktree/backport-510208-to-release-25.11
git switch --create backport-510208-to-release-25.11
git cherry-pick -x 0f1781a65ad4867af91d34b3ae1416fa22f76524
```
