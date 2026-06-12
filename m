From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.20.5 -> 0.20.6
Date: Fri, 12 Jun 2026 18:26:17 +0000
Message-ID: <530581.c4694107785@nixpkgs.nixlore.dev>
In-Reply-To: <530581@nixpkgs.nixlore.dev>
References: <530581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530581#issuecomment-4694107785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530581-to-release-25.11 origin/release-25.11
cd .worktree/backport-530581-to-release-25.11
git switch --create backport-530581-to-release-25.11
git cherry-pick -x 98b6b1ead19e38d84b69f16c9a0c3cc49bea5b17
```
