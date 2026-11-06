From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker-unwrapped: 6.29.1 -> 6.29.3
Date: Fri, 06 Nov 2026 13:26:32 +0000
Message-ID: <583968.c6685913641@nixpkgs.nixlore.dev>
In-Reply-To: <583968@nixpkgs.nixlore.dev>
References: <583968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583968#issuecomment-6685913641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583968-to-release-26.05 origin/release-26.05
cd .worktree/backport-583968-to-release-26.05
git switch --create backport-583968-to-release-26.05
git cherry-pick -x 6299a46053c4b750677f0715d542d5a7de99fa0d
```
