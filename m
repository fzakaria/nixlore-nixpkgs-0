From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}: 8 -> 10
Date: Thu, 10 Dec 2026 13:07:34 +0000
Message-ID: <599548.c7587028837@nixpkgs.nixlore.dev>
In-Reply-To: <599548@nixpkgs.nixlore.dev>
References: <599548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599548#issuecomment-7587028837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599548-to-release-26.11 origin/release-26.11
cd .worktree/backport-599548-to-release-26.11
git switch --create backport-599548-to-release-26.11
git cherry-pick -x b8b5a6b9d676c3817343a657fc700d496a956d84
```
