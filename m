From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_6: 3.6.12 -> 3.6.13, etcd_3_4: drop
Date: Tue, 07 Jul 2026 07:20:00 +0000
Message-ID: <537615.c4901184157@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615#issuecomment-4901184157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537615-to-release-26.05 origin/release-26.05
cd .worktree/backport-537615-to-release-26.05
git switch --create backport-537615-to-release-26.05
git cherry-pick -x fbc9c21eaa75b95234a1e617cf691d26583b16c7 d646fc640869b0661f8da54da98758fdacda1dcf 5ba728b5b15eb27492a0da47a1dd004ea08e391a
```
