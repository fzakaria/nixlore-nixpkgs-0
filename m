From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-multipart: 0.0.22 -> 0.0.29
Date: Fri, 22 May 2026 05:10:57 +0000
Message-ID: <512553.c4515181910@nixpkgs.nixlore.dev>
In-Reply-To: <512553@nixpkgs.nixlore.dev>
References: <512553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512553#issuecomment-4515181910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-512553-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-512553-to-staging-25.11
git switch --create backport-512553-to-staging-25.11
git cherry-pick -x 83594b903142a5f02015987a98b706416e4161ec 1355d225b662faa1bb9bdbbfce935c416e2a17a0 ba2df560b675f7f17843675cfce3422fb758745f
```
