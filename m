From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: 4.0.0 -> 4.1.1
Date: Tue, 24 Nov 2026 17:56:49 +0000
Message-ID: <591681.c7139933574@nixpkgs.nixlore.dev>
In-Reply-To: <591681@nixpkgs.nixlore.dev>
References: <591681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591681#issuecomment-7139933574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-591681-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-591681-to-staging-26.05
git switch --create backport-591681-to-staging-26.05
git cherry-pick -x a6b17131bf09117c3dc23b359873eec511c6838a
```
