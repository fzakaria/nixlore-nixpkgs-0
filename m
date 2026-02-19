From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4_6: 4.6-stable -> 4.6.1-stable
Date: Thu, 19 Feb 2026 13:43:00 +0000
Message-ID: <491826.c3927397355@nixpkgs.nixlore.dev>
In-Reply-To: <491826@nixpkgs.nixlore.dev>
References: <491826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491826#issuecomment-3927397355
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491826-to-release-25.11 origin/release-25.11
cd .worktree/backport-491826-to-release-25.11
git switch --create backport-491826-to-release-25.11
git cherry-pick -x 4d890d728bb7aff3600477b0c72783484ce7562d
```
