From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: update webpki
Date: Fri, 23 Oct 2026 20:37:39 +0000
Message-ID: <577835.c6374254442@nixpkgs.nixlore.dev>
In-Reply-To: <577835@nixpkgs.nixlore.dev>
References: <577835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577835#issuecomment-6374254442
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577835-to-release-26.05 origin/release-26.05
cd .worktree/backport-577835-to-release-26.05
git switch --create backport-577835-to-release-26.05
git cherry-pick -x cb0cc2bde80e3266db262a9dc2e13099fa8b97b5
```
