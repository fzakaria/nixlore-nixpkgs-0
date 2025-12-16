From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] maintainers/github-teams.json: Automated sync
Date: Tue, 16 Dec 2025 03:38:51 +0000
Message-ID: <471208.c3658586786@nixpkgs.nixlore.dev>
In-Reply-To: <471208@nixpkgs.nixlore.dev>
References: <471208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471208#issuecomment-3658586786
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471208-to-release-25.11 origin/release-25.11
cd .worktree/backport-471208-to-release-25.11
git switch --create backport-471208-to-release-25.11
git cherry-pick -x 809e7756f513ca1b78357783fa9f045cea383e75
```
