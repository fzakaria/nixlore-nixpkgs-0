From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add superherointj as maintainer
Date: Wed, 11 Mar 2026 21:56:26 +0000
Message-ID: <497656.c4042492519@nixpkgs.nixlore.dev>
In-Reply-To: <497656@nixpkgs.nixlore.dev>
References: <497656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497656#issuecomment-4042492519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497656-to-release-25.11 origin/release-25.11
cd .worktree/backport-497656-to-release-25.11
git switch --create backport-497656-to-release-25.11
git cherry-pick -x a739dbbbc37769aceeb82441d6e694fa3e3cbc83 2a991964ba6ff4eec4f2ba08f8ef04816f260cd3 bf428173f8c2c4f73e69c00316110dfa024d5e32 5a650db9ffccbd6648befff290c32daae6c85375 de99cf3b058cda321a66d24f3a7ab698c5c4bd25 41559d674dd77eb43ff561dccd8fb8b81a529067
```
