From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 19.7 -> 19.8
Date: Fri, 13 Mar 2026 20:52:12 +0000
Message-ID: <499283.c4057922953@nixpkgs.nixlore.dev>
In-Reply-To: <499283@nixpkgs.nixlore.dev>
References: <499283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499283#issuecomment-4057922953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499283-to-release-25.11 origin/release-25.11
cd .worktree/backport-499283-to-release-25.11
git switch --create backport-499283-to-release-25.11
git cherry-pick -x 9212c759e465f0b6850b9806a9b2f8bef8ab6205
```
