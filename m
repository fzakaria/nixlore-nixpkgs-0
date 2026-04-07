From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-cli: 0.13.24 -> 0.14.1
Date: Tue, 07 Apr 2026 05:32:32 +0000
Message-ID: <501468.c4196768793@nixpkgs.nixlore.dev>
In-Reply-To: <501468@nixpkgs.nixlore.dev>
References: <501468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501468#issuecomment-4196768793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501468-to-release-25.11 origin/release-25.11
cd .worktree/backport-501468-to-release-25.11
git switch --create backport-501468-to-release-25.11
git cherry-pick -x 7ff04b256b8471b68784421bd5d71e93aab513ed 1620187276add7ef3695494699407ec1300d881d 450a3454b0b568f93d94cf192162fd8ed7e4d0fd
```
