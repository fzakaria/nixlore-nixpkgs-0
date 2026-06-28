From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alsa-lib, alsa-ucm-conf: 1.2.16 -> 1.2.16.1
Date: Sun, 28 Jun 2026 19:16:23 +0000
Message-ID: <536198.c4827126233@nixpkgs.nixlore.dev>
In-Reply-To: <536198@nixpkgs.nixlore.dev>
References: <536198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536198#issuecomment-4827126233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-536198-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-536198-to-staging-26.05
git switch --create backport-536198-to-staging-26.05
git cherry-pick -x 91916cd91572d0553382b1b5a290b1a57d6db4a9 15d080f2505130339cb088f1a350b2fd4439db8e 2a90ef803ff71a935d1e1c7d2f4d57fe53c493c9
```
