From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.7.6 -> 1.8.0, fix CoreML support
Date: Sun, 05 Oct 2025 09:46:13 +0000
Message-ID: <447887.c3368905381@nixpkgs.nixlore.dev>
In-Reply-To: <447887@nixpkgs.nixlore.dev>
References: <447887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447887#issuecomment-3368905381
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447887-to-release-25.05 origin/release-25.05
cd .worktree/backport-447887-to-release-25.05
git switch --create backport-447887-to-release-25.05
git cherry-pick -x 5e281742a547ac9416823b8b776c27f33cd4b12b 92ac9b53236ec87960046addb36d5e092e0ba7ff
```
