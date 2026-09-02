From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] github-runner: 2.336.0 -> 2.337.0
Date: Wed, 02 Sep 2026 08:13:44 +0000
Message-ID: <558544.c5506569929@nixpkgs.nixlore.dev>
In-Reply-To: <558544@nixpkgs.nixlore.dev>
References: <558544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558544#issuecomment-5506569929
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558544-to-release-26.05 origin/release-26.05
cd .worktree/backport-558544-to-release-26.05
git switch --create backport-558544-to-release-26.05
git cherry-pick -x 193cc0c9a450ebfda8301606757d4cd33450a95f 6562a6d6fe21801e78d06e57d8f1caaae9bcd32a 594b869331162dd7e065088aa30c3071a08b4c74
```
