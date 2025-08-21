From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Thu, 21 Aug 2025 23:21:05 +0000
Message-ID: <434360.c3212342425@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#issuecomment-3212342425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434360-to-release-25.05 origin/release-25.05
cd .worktree/backport-434360-to-release-25.05
git switch --create backport-434360-to-release-25.05
git cherry-pick -x 5e2cc452717a454ca3517caf85eba3ede38d71f3 0f4642c7961dfc1348b607f47ff8c9a8cf6b3656 036be6edbae5f37143def9dba764ceb8b387b5e5 1ddbbb16715d268ff003ab7b11821cd04bb0b4e2 914c4f23461c546d580675742b0c5bd4f04b4796
```
