From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: 1.2.0 -> 1.3.0
Date: Fri, 02 Jan 2026 05:48:19 +0000
Message-ID: <473465.c3704507176@nixpkgs.nixlore.dev>
In-Reply-To: <473465@nixpkgs.nixlore.dev>
References: <473465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473465#issuecomment-3704507176
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-473465-to-release-25.11 origin/release-25.11
cd .worktree/backport-473465-to-release-25.11
git switch --create backport-473465-to-release-25.11
git cherry-pick -x 15730df1c255c9c5d1d005d7a2a192e6eb7ace81
```
