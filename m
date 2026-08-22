From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Sat, 22 Aug 2026 20:16:31 +0000
Message-ID: <461073.c5382391696@nixpkgs.nixlore.dev>
In-Reply-To: <461073@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#issuecomment-5382391696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-461073-to-release-26.05 origin/release-26.05
cd .worktree/backport-461073-to-release-26.05
git switch --create backport-461073-to-release-26.05
git cherry-pick -x d347bbc0d24b6d12583edd189413e1641bf54d05 f1935fe4c97588012a41aa2cf2cb9d466999dcd3
```
