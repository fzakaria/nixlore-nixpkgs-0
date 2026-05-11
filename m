From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 8.3.0 -> 8.4.0
Date: Mon, 11 May 2026 17:57:46 +0000
Message-ID: <518587.c4423383791@nixpkgs.nixlore.dev>
In-Reply-To: <518587@nixpkgs.nixlore.dev>
References: <518587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518587#issuecomment-4423383791
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518587-to-release-25.11 origin/release-25.11
cd .worktree/backport-518587-to-release-25.11
git switch --create backport-518587-to-release-25.11
git cherry-pick -x 72bc38b8176e39148e268b10ad236e84d2840b49
```
