From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nextcloud updates
Date: Thu, 20 Nov 2025 22:04:26 +0000
Message-ID: <463452.c3560251994@nixpkgs.nixlore.dev>
In-Reply-To: <463452@nixpkgs.nixlore.dev>
References: <463452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463452#issuecomment-3560251994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463452-to-release-25.05 origin/release-25.05
cd .worktree/backport-463452-to-release-25.05
git switch --create backport-463452-to-release-25.05
git cherry-pick -x e76bda116f59005f3ff0d73a09f7bff9c3e83a57 0f53d7f244b6619e177cee3b8b07055540fe5d73 db9e81acd6683bd2e7e6f9cc71308122ee7ae679
```
