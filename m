From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: 1.3.20-stable -> 1.3.21-stable
Date: Wed, 01 Jul 2026 05:17:40 +0000
Message-ID: <537079.c4850484728@nixpkgs.nixlore.dev>
In-Reply-To: <537079@nixpkgs.nixlore.dev>
References: <537079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537079#issuecomment-4850484728
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537079-to-release-26.05 origin/release-26.05
cd .worktree/backport-537079-to-release-26.05
git switch --create backport-537079-to-release-26.05
git cherry-pick -x 38a040264ef1833811576b104485c42175b69dd3
```
