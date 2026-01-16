From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: improve package fallbacks
Date: Fri, 16 Jan 2026 04:19:21 +0000
Message-ID: <480456.c3758069740@nixpkgs.nixlore.dev>
In-Reply-To: <480456@nixpkgs.nixlore.dev>
References: <480456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480456#issuecomment-3758069740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480456-to-release-25.11 origin/release-25.11
cd .worktree/backport-480456-to-release-25.11
git switch --create backport-480456-to-release-25.11
git cherry-pick -x 90222ce4d43311f6556eae266766e09c2ea18553 5cb866cd72fe54b4a8e3caaf56a6b75a6c2e4ad2 537368d3cb78bcaab8bf2134c570014fb09e51be cb2ca79bd0ef2c00d5c518c359d8e25bf34f9c28 67d167a0e98951792e9d1b1dab3568e767e1bb15
```
