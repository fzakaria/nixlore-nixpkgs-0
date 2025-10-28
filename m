From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/team: Prefix PR branch with create-pull-request
Date: Tue, 28 Oct 2025 14:57:58 +0000
Message-ID: <456335.c3456926639@nixpkgs.nixlore.dev>
In-Reply-To: <456335@nixpkgs.nixlore.dev>
References: <456335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456335#issuecomment-3456926639
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456335-to-release-25.05 origin/release-25.05
cd .worktree/backport-456335-to-release-25.05
git switch --create backport-456335-to-release-25.05
git cherry-pick -x 72d9fc32fe1b4b7613b5505d647b82a5b8ba6014
```
