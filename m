From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nh,nh-unwrapped}: fix search; add mdaniels5757 as co-maintainer
Date: Tue, 09 Dec 2025 16:05:51 +0000
Message-ID: <469136.c3633049062@nixpkgs.nixlore.dev>
In-Reply-To: <469136@nixpkgs.nixlore.dev>
References: <469136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469136#issuecomment-3633049062
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469136-to-release-25.11 origin/release-25.11
cd .worktree/backport-469136-to-release-25.11
git switch --create backport-469136-to-release-25.11
git cherry-pick -x 1a358ae84330cab20403c8edd673d1d16ef0d127 17a6b18eb6db41cd9e03d86cdafb87077b401aa2
```
