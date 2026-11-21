From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: patch CVE-2026-131873 and CVE-2026-131874
Date: Sat, 21 Nov 2026 15:55:42 +0000
Message-ID: <591259.c7065246593@nixpkgs.nixlore.dev>
In-Reply-To: <591259@nixpkgs.nixlore.dev>
References: <591259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591259#issuecomment-7065246593
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591259-to-release-26.05 origin/release-26.05
cd .worktree/backport-591259-to-release-26.05
git switch --create backport-591259-to-release-26.05
git cherry-pick -x 90dcb057a8df88d7127174bb15ea65abab45a7c5
```
