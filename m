From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 22:49:06 +0000
Message-ID: <472219.c3733643390@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#issuecomment-3733643390
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472219-to-release-25.11 origin/release-25.11
cd .worktree/backport-472219-to-release-25.11
git switch --create backport-472219-to-release-25.11
git cherry-pick -x fc6cc917dfe431cc27a59158c48a747b6fc188ec 26c458685cfbbdd39dc9fdaad4eafd45298e74e9 e78cce18cf3a3783548abc419b18f8f146efc35c 38699d9c3e54fbe6c57ff84cac2d6f185769d673 447c9962b3ca345a21c05856ee79ed3bee02e017 56ea2b2f9628cb8c143097df94e4c8035b8bebb3 f68a96015865799c10242374c07a8cd950351b48 7b6ad04342f34d551aeae3a08e9fe7919d0f419c 3d00fdf5d7290167b3d351152d7a9a3700d3b79a
```
