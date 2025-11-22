From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Sat, 22 Nov 2025 10:10:23 +0000
Message-ID: <463349.c3566398517@nixpkgs.nixlore.dev>
In-Reply-To: <463349@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#issuecomment-3566398517
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463349-to-release-25.05 origin/release-25.05
cd .worktree/backport-463349-to-release-25.05
git switch --create backport-463349-to-release-25.05
git cherry-pick -x 936f1a6066df7b5c4972e78cf3f1b7b9811c6d33 9e758ac3ffa04001edc24ade64c2e96b74d516b1 97c48561dda88cc5993b1ea670763e246e6f31c2
```
