From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 02:02:48 +0000
Message-ID: <592639.c7180404799@nixpkgs.nixlore.dev>
In-Reply-To: <592639@nixpkgs.nixlore.dev>
References: <592639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592639#issuecomment-7180404799
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592639-to-release-26.05 origin/release-26.05
cd .worktree/backport-592639-to-release-26.05
git switch --create backport-592639-to-release-26.05
git cherry-pick -x 6927c1f8717c72503b9090db6ada6277336d4e76
```
