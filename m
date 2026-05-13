From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use correct equicord path
Date: Wed, 13 May 2026 09:45:29 +0000
Message-ID: <446456.c4439587037@nixpkgs.nixlore.dev>
In-Reply-To: <446456@nixpkgs.nixlore.dev>
References: <446456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446456#issuecomment-4439587037
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-446456-to-release-25.11 origin/release-25.11
cd .worktree/backport-446456-to-release-25.11
git switch --create backport-446456-to-release-25.11
git cherry-pick -x 0a62476e1f62efc4a54e0f386e11fcd8f0e26105
```
