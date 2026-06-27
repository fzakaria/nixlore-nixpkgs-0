From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Sat, 27 Jun 2026 15:02:59 +0000
Message-ID: <525381.c4818589133@nixpkgs.nixlore.dev>
In-Reply-To: <525381@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#issuecomment-4818589133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-525381-to-release-26.05 origin/release-26.05
cd .worktree/backport-525381-to-release-26.05
git switch --create backport-525381-to-release-26.05
git cherry-pick -x e1d34cf7add373c352be43147f8e759d13fde764 893ae213cabc75762bfd953c0ecf67c0e1368340 d93350e0c21f22d4b0f97277714202f098326fd2
```
