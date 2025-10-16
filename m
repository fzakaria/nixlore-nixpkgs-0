From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-markdown: 0.19.0 -> 0.20.0
Date: Thu, 16 Oct 2025 20:38:18 +0000
Message-ID: <452576.c3412761203@nixpkgs.nixlore.dev>
In-Reply-To: <452576@nixpkgs.nixlore.dev>
References: <452576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452576#issuecomment-3412761203
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452576-to-release-25.05 origin/release-25.05
cd .worktree/backport-452576-to-release-25.05
git switch --create backport-452576-to-release-25.05
git cherry-pick -x c456834b28190337fc24073f728cb98cf28dc21c
```
