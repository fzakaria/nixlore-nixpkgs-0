From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: apply patches for CVE-2025-11677 and CVE-2025-11678
Date: Sun, 02 Nov 2025 11:16:34 +0000
Message-ID: <456575.c3477876827@nixpkgs.nixlore.dev>
In-Reply-To: <456575@nixpkgs.nixlore.dev>
References: <456575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456575#issuecomment-3477876827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456575-to-release-25.05 origin/release-25.05
cd .worktree/backport-456575-to-release-25.05
git switch --create backport-456575-to-release-25.05
git cherry-pick -x 8a8e9a8312c65a0bc28ec6b0c7fc19a0ce394a31
```
