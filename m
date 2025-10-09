From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scom: 1.2 -> 1.2.1
Date: Thu, 09 Oct 2025 14:13:58 +0000
Message-ID: <450282.c3386075225@nixpkgs.nixlore.dev>
In-Reply-To: <450282@nixpkgs.nixlore.dev>
References: <450282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450282#issuecomment-3386075225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450282-to-release-25.05 origin/release-25.05
cd .worktree/backport-450282-to-release-25.05
git switch --create backport-450282-to-release-25.05
git cherry-pick -x e13973fb25665ac69f7debfbfea5a0d548717fb5
```
