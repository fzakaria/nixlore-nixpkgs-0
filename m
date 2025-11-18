From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx: add versionCheckHook; adopt
Date: Tue, 18 Nov 2025 16:45:57 +0000
Message-ID: <458220.c3548561525@nixpkgs.nixlore.dev>
In-Reply-To: <458220@nixpkgs.nixlore.dev>
References: <458220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458220#issuecomment-3548561525
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458220-to-release-25.05 origin/release-25.05
cd .worktree/backport-458220-to-release-25.05
git switch --create backport-458220-to-release-25.05
git cherry-pick -x 841e8f923163436422e4f6bdac67aaf20dc6e438 ae803875fa0c82970b1c8c54aaecd84f246e1445
```
