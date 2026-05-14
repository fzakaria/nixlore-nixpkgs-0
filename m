From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_4: 2.4.1 -> 2.4.2; zfs_2_3: 2.3.6 -> 2.3.7; nixosTests.zfs: fix and test with systemd stage 1
Date: Thu, 14 May 2026 08:23:42 +0000
Message-ID: <519944.c4448987412@nixpkgs.nixlore.dev>
In-Reply-To: <519944@nixpkgs.nixlore.dev>
References: <519944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519944#issuecomment-4448987412
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519944-to-release-25.11 origin/release-25.11
cd .worktree/backport-519944-to-release-25.11
git switch --create backport-519944-to-release-25.11
git cherry-pick -x f165a42ec0ce7c7542542e058e4a019dff36df74 4b45e5c778fab0f68932d649ad391401a8986d17 3b309571891dd7985f32b2c1b755aead316ebe08 5a71c7cdef40248a52ff95350e4853095d2fd9eb
```
