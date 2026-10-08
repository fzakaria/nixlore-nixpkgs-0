From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Thu, 08 Oct 2026 17:51:37 +0000
Message-ID: <571443.c6065819872@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443#issuecomment-6065819872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-571443-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-571443-to-staging-26.05
git switch --create backport-571443-to-staging-26.05
git cherry-pick -x 416cfd3811459b80fe8d0f27f2fb238f4a1f0013 988907011abdcfeceaa2001ebb3b0ad65ad502ac 26f4563fbc963fd87a2b0904d45b57682e63e7a6
```
