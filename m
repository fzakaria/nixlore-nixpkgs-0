From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipeline: fix playback errors; overhaul build
Date: Mon, 05 Jan 2026 10:40:33 +0000
Message-ID: <470280.c3709883936@nixpkgs.nixlore.dev>
In-Reply-To: <470280@nixpkgs.nixlore.dev>
References: <470280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470280#issuecomment-3709883936
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470280-to-release-25.11 origin/release-25.11
cd .worktree/backport-470280-to-release-25.11
git switch --create backport-470280-to-release-25.11
git cherry-pick -x 6f9b6f8d15d0c567cabb072d511c779c6c971310 facd5effd970a92d79a5cc0ac162ecf64283e65a ce7636811b2b63d30efa1adb78e602c64481fd71
```
