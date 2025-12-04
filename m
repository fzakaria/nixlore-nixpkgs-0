From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-{web,desktop}: 1.12.3 -> 1.12.6
Date: Thu, 04 Dec 2025 15:33:48 +0000
Message-ID: <465374.c3612830397@nixpkgs.nixlore.dev>
In-Reply-To: <465374@nixpkgs.nixlore.dev>
References: <465374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465374#issuecomment-3612830397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465374-to-release-25.05 origin/release-25.05
cd .worktree/backport-465374-to-release-25.05
git switch --create backport-465374-to-release-25.05
git cherry-pick -x 018d5a1c726837ecd52ccb38e918a7c9110c69a3 58586fea04e5231c932648343b619bc254126acb d45d12e45162c019a1b6921dc1d95cca373c4459 c2be4f810a06545befc4acb55ee377d0666767d3 d1bc225b837f621fa9bfc804886cc8f43fa05851
```
