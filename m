From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi: 0.58.0 -> 0.59.0
Date: Fri, 31 Oct 2025 09:52:38 +0000
Message-ID: <456779.c3472207126@nixpkgs.nixlore.dev>
In-Reply-To: <456779@nixpkgs.nixlore.dev>
References: <456779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456779#issuecomment-3472207126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456779-to-release-25.05 origin/release-25.05
cd .worktree/backport-456779-to-release-25.05
git switch --create backport-456779-to-release-25.05
git cherry-pick -x 5141623b342edc8eccbe2f919620538b3cabbde7
```
