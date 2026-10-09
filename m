From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update inomish
Date: Fri, 09 Oct 2026 15:12:44 +0000
Message-ID: <572138.c6083704716@nixpkgs.nixlore.dev>
In-Reply-To: <572138@nixpkgs.nixlore.dev>
References: <572138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572138#issuecomment-6083704716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572138-to-release-26.05 origin/release-26.05
cd .worktree/backport-572138-to-release-26.05
git switch --create backport-572138-to-release-26.05
git cherry-pick -x bcfdd8836b0c3c8eeeb301d22f0f6d954cf7b6a5
```
