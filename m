From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox: 143.0.4 -> 144.0; 140.3.1esr -> 140.4.0esr
Date: Tue, 14 Oct 2025 00:42:45 +0000
Message-ID: <451812.c3399549135@nixpkgs.nixlore.dev>
In-Reply-To: <451812@nixpkgs.nixlore.dev>
References: <451812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451812#issuecomment-3399549135
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451812-to-release-25.05 origin/release-25.05
cd .worktree/backport-451812-to-release-25.05
git switch --create backport-451812-to-release-25.05
git cherry-pick -x b4992fa0ac66c971ca8c34a03fe947623aa158cf c68f9eafe47dcc49b93e1bbf4bc7bb27bf683efc a2028c943bc38ee544dcd9676f1021c2abad101d dd550ca29c83022618967f6fa2e0d4e9654ad395
```
