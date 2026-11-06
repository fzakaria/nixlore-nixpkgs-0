From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.11.7 -> 2.11.9
Date: Fri, 06 Nov 2026 12:48:00 +0000
Message-ID: <583576.c6685173001@nixpkgs.nixlore.dev>
In-Reply-To: <583576@nixpkgs.nixlore.dev>
References: <583576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583576#issuecomment-6685173001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583576-to-release-26.05 origin/release-26.05
cd .worktree/backport-583576-to-release-26.05
git switch --create backport-583576-to-release-26.05
git cherry-pick -x 5379068c65097fca0e9e775d5a113e9ebd0bb267
```
