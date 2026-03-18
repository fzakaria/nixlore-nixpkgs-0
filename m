From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 6.1.1 -> 6.1.2
Date: Wed, 18 Mar 2026 15:01:40 +0000
Message-ID: <500738.c4083241947@nixpkgs.nixlore.dev>
In-Reply-To: <500738@nixpkgs.nixlore.dev>
References: <500738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500738#issuecomment-4083241947
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500738-to-release-25.11 origin/release-25.11
cd .worktree/backport-500738-to-release-25.11
git switch --create backport-500738-to-release-25.11
git cherry-pick -x ccd0f1be6edbe616b2d289daa89311b6a5b3989a
```
