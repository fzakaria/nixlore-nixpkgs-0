From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Thu, 23 Oct 2025 11:26:45 +0000
Message-ID: <452197.c3436439397@nixpkgs.nixlore.dev>
In-Reply-To: <452197@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#issuecomment-3436439397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452197-to-release-25.05 origin/release-25.05
cd .worktree/backport-452197-to-release-25.05
git switch --create backport-452197-to-release-25.05
git cherry-pick -x 936aa39307a68f70b824d4807736986139767451 8f53ef33326c5e98d779be598bcaa85ee99fbe42 cdeec81a567f40c5842ac241285231d47fc71c4f
```
