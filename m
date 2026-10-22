From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 09:50:48 +0000
Message-ID: <576950.c6337853956@nixpkgs.nixlore.dev>
In-Reply-To: <576950@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#issuecomment-6337853956
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576950-to-release-26.05 origin/release-26.05
cd .worktree/backport-576950-to-release-26.05
git switch --create backport-576950-to-release-26.05
git cherry-pick -x 782a21d6eeae9d566c950cba847c59fdaa5ef72b
```
