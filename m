From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: 1.11.2 -> 1.11.3, tinyproxy: add patch for CVE-2026-31842
Date: Tue, 14 Apr 2026 15:14:45 +0000
Message-ID: <509511.c4245031029@nixpkgs.nixlore.dev>
In-Reply-To: <509511@nixpkgs.nixlore.dev>
References: <509511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509511#issuecomment-4245031029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-509511-to-release-25.11 origin/release-25.11
cd .worktree/backport-509511-to-release-25.11
git switch --create backport-509511-to-release-25.11
git cherry-pick -x a71c54dc3547cbdac3b78caf17860de65946d4c8 a0ecf8fa7e9d42563bbce0535b3cba8034bff424
```
