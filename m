From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: 4.0.6.25-29387 -> 4.1.0.19-29668 for darwin
Date: Tue, 19 Aug 2025 16:41:55 +0000
Message-ID: <435017.c3201465010@nixpkgs.nixlore.dev>
In-Reply-To: <435017@nixpkgs.nixlore.dev>
References: <435017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435017#issuecomment-3201465010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435017-to-release-25.05 origin/release-25.05
cd .worktree/backport-435017-to-release-25.05
git switch --create backport-435017-to-release-25.05
git cherry-pick -x 3507cf70c635e72c9a38daad9d61490cebcb2e88
```
