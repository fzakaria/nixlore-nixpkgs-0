From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: 2025.1.0 -> 2025.2.0
Date: Sun, 30 Nov 2025 21:10:16 +0000
Message-ID: <466632.c3593402086@nixpkgs.nixlore.dev>
In-Reply-To: <466632@nixpkgs.nixlore.dev>
References: <466632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466632#issuecomment-3593402086
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466632-to-release-25.11 origin/release-25.11
cd .worktree/backport-466632-to-release-25.11
git switch --create backport-466632-to-release-25.11
git cherry-pick -x 1ac82f17eacec0f53e711c684c38cf249d0b6ef4 8206ad883bca78805853803ff45f5f424b24e467 886ebc96f9e1ffc090e85fd5b097897dd543e525 9149eb886a1b1dfde142762bee242a490d91d83f f07e9f675377365b1c07ec185f3c717b407649b2
```
