From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.7.3851.56 -> 7.7.3851.58
Date: Fri, 05 Dec 2025 13:10:33 +0000
Message-ID: <468073.c3616876247@nixpkgs.nixlore.dev>
In-Reply-To: <468073@nixpkgs.nixlore.dev>
References: <468073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468073#issuecomment-3616876247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-468073-to-release-25.05 origin/release-25.05
cd .worktree/backport-468073-to-release-25.05
git switch --create backport-468073-to-release-25.05
git cherry-pick -x 2f6f630876b21a2b025de5a659668721ba79f76a
```
