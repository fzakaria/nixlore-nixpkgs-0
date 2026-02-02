From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: 1.3.11-stable -> 1.3.13-stable
Date: Mon, 02 Feb 2026 08:09:31 +0000
Message-ID: <485853.c3833602794@nixpkgs.nixlore.dev>
In-Reply-To: <485853@nixpkgs.nixlore.dev>
References: <485853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485853#issuecomment-3833602794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485853-to-release-25.11 origin/release-25.11
cd .worktree/backport-485853-to-release-25.11
git switch --create backport-485853-to-release-25.11
git cherry-pick -x 0e4f602f11bc9f0a099b9d02ae5b9bf17510779c
```
