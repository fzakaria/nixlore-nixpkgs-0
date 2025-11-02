From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.2.2 -> 7.2.4
Date: Sun, 02 Nov 2025 10:01:59 +0000
Message-ID: <454467.c3477818474@nixpkgs.nixlore.dev>
In-Reply-To: <454467@nixpkgs.nixlore.dev>
References: <454467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454467#issuecomment-3477818474
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-454467-to-release-25.05 origin/release-25.05
cd .worktree/backport-454467-to-release-25.05
git switch --create backport-454467-to-release-25.05
git cherry-pick -x 8d4def53f8b47ff199311650590e5aa34e99a3f5 a9ba0af96148ada4d131a9a033823f97bf00c7c1
```
