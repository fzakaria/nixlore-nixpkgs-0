From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: keep private key out of store
Date: Mon, 02 Nov 2026 14:57:13 +0000
Message-ID: <582262.c6580312614@nixpkgs.nixlore.dev>
In-Reply-To: <582262@nixpkgs.nixlore.dev>
References: <582262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582262#issuecomment-6580312614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582262-to-release-26.05 origin/release-26.05
cd .worktree/backport-582262-to-release-26.05
git switch --create backport-582262-to-release-26.05
git cherry-pick -x 56988ff06491caf157f136c2abba12460ed5669b
```
