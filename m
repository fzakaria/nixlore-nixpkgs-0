From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 05 Aug 2025 18:05:18 +0000
Message-ID: <427460.c3156103692@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#issuecomment-3156103692
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427460-to-release-25.05 origin/release-25.05
cd .worktree/backport-427460-to-release-25.05
git switch --create backport-427460-to-release-25.05
git cherry-pick -x d3caafc32f68040ba90848d73555c8ed304af02d fed181fac11b376fc242c4805b91d852902fbc35 a7b3b2584a7b9f204f634714fe9fbe3a3965b06c
```
