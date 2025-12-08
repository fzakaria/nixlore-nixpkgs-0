From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.21.0 -> 0.21.3
Date: Mon, 08 Dec 2025 23:08:01 +0000
Message-ID: <469090.c3629404730@nixpkgs.nixlore.dev>
In-Reply-To: <469090@nixpkgs.nixlore.dev>
References: <469090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469090#issuecomment-3629404730
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469090-to-release-25.11 origin/release-25.11
cd .worktree/backport-469090-to-release-25.11
git switch --create backport-469090-to-release-25.11
git cherry-pick -x 0191a1fc0a46ecfe07b5ff400270ed7ccaad0e9b
```
