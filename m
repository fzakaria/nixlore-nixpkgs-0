From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.8.4 -> 0.8.5
Date: Tue, 24 Mar 2026 11:09:40 +0000
Message-ID: <502437.c4117336688@nixpkgs.nixlore.dev>
In-Reply-To: <502437@nixpkgs.nixlore.dev>
References: <502437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502437#issuecomment-4117336688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-502437-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-502437-to-staging-25.11
git switch --create backport-502437-to-staging-25.11
git cherry-pick -x 81aba0fbbe17f0b4df0e3d22a7e9d14e8e649555
```
